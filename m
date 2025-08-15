From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clippy: fix cross linting
Date: Fri, 15 Aug 2025 17:38:17 +0000
Message-ID: <434028.patch.5c92e9254c5a@nixpkgs.nixlore.dev>
In-Reply-To: <434028@nixpkgs.nixlore.dev>
References: <434028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434028/commits/5c92e9254c5abb72f1315734848d73bc2baa8e08
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clippy uses `clippy-driver` for linting, which needs to be pointed to the
correct sysroot, just like our rustc.

Fixes: https://github.com/NixOS/nixpkgs/issues/278508
---
 .../compilers/rust/clippy-wrapper.nix         | 34 +++++++++++++++++++
 pkgs/development/compilers/rust/default.nix   |  8 ++---
 2 files changed, 36 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/compilers/rust/clippy-wrapper.nix

diff --git a/pkgs/development/compilers/rust/clippy-wrapper.nix b/pkgs/development/compilers/rust/clippy-wrapper.nix
new file mode 100644
index 000000000000..623463a23a97
--- /dev/null
+++ b/pkgs/development/compilers/rust/clippy-wrapper.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  runCommand,
+  clippy-unwrapped,
+  rustc-unwrapped,
+  makeWrapper,
+}:
+
+runCommand "${clippy-unwrapped.pname}-wrapper-${clippy-unwrapped.version}"
+  {
+    preferLocalBuild = true;
+    strictDeps = true;
+    inherit (clippy-unwrapped) outputs;
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    meta = clippy-unwrapped.meta // {
+      description = "${clippy-unwrapped.meta.description} (wrapper script)";
+      priority = 10;
+    };
+  }
+
+  ''
+    mkdir -p $out/bin
+    makeWrapper ${clippy-unwrapped}/bin/cargo-clippy $out/bin/cargo-clippy \
+      --set-default SYSROOT ${rustc-unwrapped}
+
+    makeWrapper ${clippy-unwrapped}/bin/clippy-driver $out/bin/clippy-driver \
+      --set-default SYSROOT ${rustc-unwrapped}
+
+    ${lib.concatMapStrings (output: "ln -s ${clippy-unwrapped.${output}} \$${output}\n") (
+      lib.remove "out" clippy-unwrapped.outputs
+    )}
+  ''
diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
index d933d3dedc18..af5782407cbe 100644
--- a/pkgs/development/compilers/rust/default.nix
+++ b/pkgs/development/compilers/rust/default.nix
@@ -127,12 +127,8 @@ in
             self.callPackage ./cargo_cross.nix { };
         cargo-auditable = self.callPackage ./cargo-auditable.nix { };
         cargo-auditable-cargo-wrapper = self.callPackage ./cargo-auditable-cargo-wrapper.nix { };
-        clippy = self.callPackage ./clippy.nix {
-          # We want to use self, not buildRustPackages, so that
-          # buildPackages.clippy uses the cross compiler and supports
-          # linting for the target platform.
-          rustPlatform = makeRustPlatform self;
-        };
+        clippy-unwrapped = self.callPackage ./clippy.nix { };
+        clippy = if !fastCross then self.clippy-unwrapped else self.callPackage ./clippy-wrapper.nix { };
       }
     );
   };
