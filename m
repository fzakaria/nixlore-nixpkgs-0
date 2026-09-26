From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/51] paperclip: build the runner from the full source tree
Date: Sat, 26 Sep 2026 21:01:12 +0000
Message-ID: <567242.patch.6c202a38947d@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/6c202a38947d8f6bf5f54b06770a18fc69a7cd2f
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Runner tests read repository-root fixtures through CARGO_MANIFEST_DIR,
such as tests/runner-e2e/fixtures/native-completion/. A source narrowed
to packages/paperclip-runner fails to compile those tests. Keep the
whole tree and point cargoRoot and the test patches at the package path.
---
 pkgs/by-name/pa/paperclip/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index 8d99c5badcb4..bc9d11dcb5d9 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -54,9 +54,11 @@ let
     inherit version;
     strictDeps = true;
     __structuredAttrs = true;
-    src = "${src}/packages/paperclip-runner";
-    cargoRoot = "runner";
-    buildAndTestSubdir = "runner";
+    # Runner tests read repository-root fixtures through CARGO_MANIFEST_DIR,
+    # so keep the whole source tree rather than the package subdirectory.
+    inherit src;
+    cargoRoot = "packages/paperclip-runner/runner";
+    buildAndTestSubdir = "packages/paperclip-runner/runner";
     # Keep the exact lockfile from the pinned source in nixpkgs: reading a
     # fetched derivation at evaluation time fails with IFD disabled in CI.
     cargoLock.lockFile = ./Cargo.lock;
@@ -70,12 +72,12 @@ let
       which
     ];
     postPatch = ''
-      substituteInPlace runner/crates/runner-core/tests/process_supervisor.rs \
+      substituteInPlace packages/paperclip-runner/runner/crates/runner-core/tests/process_supervisor.rs \
         --replace-fail '"/usr/bin/which"' '"${which}/bin/which"'
       # This process-exit probe clears PATH before spawning kill.
-      substituteInPlace runner/crates/runner-core/tests/native_provider_backend.rs \
+      substituteInPlace packages/paperclip-runner/runner/crates/runner-core/tests/native_provider_backend.rs \
         --replace-fail 'Command::new("kill")' 'Command::new("${procps}/bin/kill")'
-      substituteInPlace runner/crates/runner-core/src/process_supervisor.rs \
+      substituteInPlace packages/paperclip-runner/runner/crates/runner-core/src/process_supervisor.rs \
         --replace-fail 'Command::new("kill")' 'Command::new("${procps}/bin/kill")'
     '';
   };
