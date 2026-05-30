From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniux: 0.10.0 -> 0.12.0
Date: Sat, 30 May 2026 11:36:06 +0000
Message-ID: <525531.c4582704099@nixpkgs.nixlore.dev>
In-Reply-To: <525531@nixpkgs.nixlore.dev>
References: <525531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525531#issuecomment-4582704099
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review sets `$TMPDIR` and `$TMP` to a custom directory under /tmp
```
[nix-shell:~/.cache/nixpkgs-review/pr-525531-1]$ echo $TMPDIR
/tmp/nix-shell-1167128-1069373099
[nix-shell:~/.cache/nixpkgs-review/pr-525531-1]$ echo $TMP
/tmp/nix-shell-1167128-1069373099
```
oniux uses [tempfile::NamedTempFile](https://docs.rs/tempfile/latest/tempfile/struct.NamedTempFile.html) which uses [tempfile::env::temp_dir](https://docs.rs/tempfile/latest/tempfile/env/fn.temp_dir.html) which asks in std. And std honors the environment variables mentioned above. It is broken for `TMPDIR`s under `/tmp`.

To reproduce the problem:
```
mkdir /tmp/foobar
export TMPDIR=/tmp/foobar
oniux curl -sSf https://check.torproject.org/api/ip
```
---

I patched it locally.
Because processes inside the sandbox may also rely on `TMPDIR`, the variable needs to be removed or replaced. (e.g. using `mktemp` inside a shell spawned with `oniux bash`)
```diff
diff --git a/src/main.rs b/src/main.rs
index c203ce2..a7767bb 100644
--- a/src/main.rs
+++ b/src/main.rs
@@ -79,11 +79,13 @@ fn gen_stack() -> Vec<u8> {
 }
 
 fn isolation(parent: UnixDatagram, uid: Uid, gid: Gid, args: &Args) -> Result<ExitStatus> {
+    let tmp = PathBuf::from("/tmp");
     // Initialize the mount namespace properly.
     mount::init_namespace()?;
     mount::procfs(&PathBuf::from("/proc"))?;
     if !args.no_private_tmp {
-        mount::tmpfs(&PathBuf::from("/tmp"))?;
+        mount::tmpfs(&tmp)?;
+        tempfile::env::override_temp_dir(&tmp).map_err(|_| anyhow!("cannot override temp_dir twice"))?;
     }
     debug!("finished mount namespace setup");
 
@@ -172,6 +174,9 @@ fn isolation(parent: UnixDatagram, uid: Uid, gid: Gid, args: &Args) -> Result<Ex
             format!("socks5h://localhost:{}", args.socks_port),
         );
     }
+    if !args.no_private_tmp {
+        command.env("TMPDIR", tmp);
+    }
     let mut child = command.spawn().context("failed to spawn command")?;
     Ok(child.wait()?)
 }

```
This worked for my testcase, but:
- The `override_temp_dir` docs say you should only use it, if really really neccessary.
- What about `TMP`? Is anything using that?

CC: @cvengler
