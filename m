From: "DanConwayDev" <DanConwayDev@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] ngit-grasp: make the subprocess reaping check portable
Date: Fri, 18 Sep 2026 15:07:50 +0000
Message-ID: <564621.patch.61e2b5a0ebc3@nixpkgs.nixlore.dev>
In-Reply-To: <564621@nixpkgs.nixlore.dev>
References: <564621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564621/commits/61e2b5a0ebc30c47e494f665e26c1008f531a700
X-GitHub-Login: DanConwayDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The drop regression uses /proc/<pid> to observe child lifetime. That path
is absent on Darwin, so the test fails before dropping the child and blocks
both Grasp and ngit package builds on that platform.

Patch the test to observe the existing reaper through a cfg(test) oneshot
channel sent after child.wait() completes. Assert that the child starts
alive and finishes with SIGKILL within the existing five-second deadline.
This retains kill-and-reap coverage without a process-filesystem assumption.
The observer is absent from installed binaries; no tests are excluded.

Validation: the patch applies to v3.1.1. All three subprocess module tests
pass in a focused Linux harness with the release's Tokio 1.53.3; the harness
stubs only unrelated Git environment scrubbing. Non-test code also compiles.
Nix formatting, instantiation and whitespace checks pass. Full package and
Darwin execution remain for the review workflow; this is not yet upstream.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ng/ngit-grasp/package.nix        |  3 +
 .../ng/ngit-grasp/portable-reaper-test.patch  | 84 +++++++++++++++++++
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/ng/ngit-grasp/portable-reaper-test.patch

diff --git a/pkgs/by-name/ng/ngit-grasp/package.nix b/pkgs/by-name/ng/ngit-grasp/package.nix
index 2af7c3171923..afbe38ddd5a6 100644
--- a/pkgs/by-name/ng/ngit-grasp/package.nix
+++ b/pkgs/by-name/ng/ngit-grasp/package.nix
@@ -29,6 +29,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-tEexJf5fU7Ew76w4xs5MuGETE4gthT/5iouyCK5Tf7s=";
 
+  # Observe reaper completion without assuming a Linux /proc filesystem.
+  patches = [ ./portable-reaper-test.patch ];
+
   postPatch = ''
     # These tests create executable scripts at runtime, after shebang patching.
     substituteInPlace tests/git_response_streaming.rs \
diff --git a/pkgs/by-name/ng/ngit-grasp/portable-reaper-test.patch b/pkgs/by-name/ng/ngit-grasp/portable-reaper-test.patch
new file mode 100644
index 000000000000..852917f50d8a
--- /dev/null
+++ b/pkgs/by-name/ng/ngit-grasp/portable-reaper-test.patch
@@ -0,0 +1,84 @@
+Subject: [PATCH] test(git): observe reaping without a Linux proc filesystem
+
+The process-table assertion fails on Darwin, where /proc is absent. Use a
+cfg(test) completion channel from the existing reaper, and assert the wait
+result reports SIGKILL. The notification is sent only after child.wait()
+completes. The installed binary has no observer or behavioural change.
+
+--- a/src/git/subprocess.rs
++++ b/src/git/subprocess.rs
+@@ -14,6 +14,8 @@
+ pub struct GitSubprocess {
+     /// `None` once the child has been reaped.
+     child: Option<Child>,
++    #[cfg(test)]
++    reaped: Option<tokio::sync::oneshot::Sender<std::io::Result<std::process::ExitStatus>>>,
+ }
+ 
+ impl GitSubprocess {
+@@ -98,7 +100,11 @@
+ 
+         let child = cmd.spawn()?;
+ 
+-        Ok(Self { child: Some(child) })
++        Ok(Self {
++            child: Some(child),
++            #[cfg(test)]
++            reaped: None,
++        })
+     }
+ 
+     /// Get a mutable reference to stdin
+@@ -156,8 +162,16 @@
+             // Blocking tasks cannot be aborted by task cancellation or runtime
+             // shutdown, so the killed child is always reaped.
+             let reaper = runtime.clone();
++            #[cfg(test)]
++            let reaped = self.reaped.take();
+             runtime.spawn_blocking(move || {
+-                let _ = reaper.block_on(child.wait());
++                let result = reaper.block_on(child.wait());
++                #[cfg(test)]
++                if let Some(reaped) = reaped {
++                    let _ = reaped.send(result);
++                }
++                #[cfg(not(test))]
++                let _ = result;
+             });
+         }
+     }
+@@ -182,21 +196,22 @@
+ 
+     #[tokio::test]
+     async fn dropped_subprocess_is_killed_and_reaped() {
++        use std::os::unix::process::ExitStatusExt;
++
+         let repo = create_bare_repo();
+-        let child =
++        let mut child =
+             GitSubprocess::spawn(GitService::ReceivePack, repo.path(), false, None).unwrap();
+-        let pid = child.child.as_ref().unwrap().id().unwrap();
+-        let process = std::path::PathBuf::from(format!("/proc/{pid}"));
+-        assert!(process.exists());
++        assert!(child.child.as_mut().unwrap().try_wait().unwrap().is_none());
++        let (reaped, completion) = tokio::sync::oneshot::channel();
++        child.reaped = Some(reaped);
+         drop(child);
+-        // A killed but unreaped child remains visible as a zombie.
+-        tokio::time::timeout(std::time::Duration::from_secs(5), async {
+-            while process.exists() {
+-                tokio::task::yield_now().await;
+-            }
+-        })
+-        .await
+-        .expect("dropped child was not reaped");
++        // Observe completion of the actual reaper instead of Linux's /proc.
++        let status = tokio::time::timeout(std::time::Duration::from_secs(5), completion)
++            .await
++            .expect("dropped child was not reaped")
++            .expect("reaper did not report completion")
++            .expect("failed to reap child");
++        assert_eq!(status.signal(), Some(libc::SIGKILL));
+     }
+ 
+     #[tokio::test]
