From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] what: init at 329
Date: Tue, 22 Sep 2026 02:26:21 +0000
Message-ID: <565702.patch.ec921fc78c78@nixpkgs.nixlore.dev>
In-Reply-To: <565702@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702/commits/ec921fc78c788517336428139c05e4aafb7f9033
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/what/package.nix | 61 ++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/wh/what/package.nix

diff --git a/pkgs/by-name/wh/what/package.nix b/pkgs/by-name/wh/what/package.nix
new file mode 100644
index 000000000000..99ecc00d760d
--- /dev/null
+++ b/pkgs/by-name/wh/what/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  darwin,
+  stdenv,
+}:
+
+# Building all of shell_cmds on non-Darwin platforms is too much work, but `what` may be useful.
+# In particular, it’s (theoretically) needed by Swift Build.
+stdenv.mkDerivation (
+  {
+    pname = "what";
+    version = lib.getVersion darwin.shell_cmds;
+
+    outputs = [
+      "out"
+      "man"
+    ];
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    meta = {
+      description = "Show what versions were used to construct an object file";
+      platforms = lib.platforms.unix;
+      inherit (darwin.shell_cmds.meta) homepage license teams;
+    };
+  }
+  // (
+    if stdenv.hostPlatform.isDarwin then
+      {
+        buildCommand = ''
+          mkdir -p "$out/bin" "$man/share/man/man1"
+          ln -s ${lib.getExe' darwin.shell_cmds "what"} "$out/bin/what"
+          ln -s ${lib.getMan darwin.shell_cmds}/share/man/man1/what.1.gz "$man/share/man/man1/what.1.gz"
+        '';
+      }
+    else
+      {
+        inherit (darwin.shell_cmds) src;
+
+        configurePhase = ''
+          runHook preConfigure
+          mkdir build
+          runHook postConfigure
+        '';
+
+        buildPhase = ''
+          runHook preBuild
+          $CC -O3 -D__FBSDID\(n\)= what/what.c -o build/what
+          runHook postBuild
+        '';
+
+        installPhase = ''
+          runHook preInstall
+          install -m755 -D build/what "$out/bin/what"
+          install -m755 -D what/what.1 "$man/share/man/man1/what.1"
+          runHook postInstall
+        '';
+      }
+  )
+)
