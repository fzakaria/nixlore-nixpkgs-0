From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dexdump: init as standalone tool for smaller closure size
Date: Sun, 08 Feb 2026 00:51:53 +0000
Message-ID: <488153.patch.048bb361cb45@nixpkgs.nixlore.dev>
In-Reply-To: <488153@nixpkgs.nixlore.dev>
References: <488153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488153/commits/048bb361cb45d02a3f45190546e9e70b82b6f8b4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dexdump/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100755 pkgs/by-name/de/dexdump/package.nix

diff --git a/pkgs/by-name/de/dexdump/package.nix b/pkgs/by-name/de/dexdump/package.nix
new file mode 100755
index 000000000000..b738f699295a
--- /dev/null
+++ b/pkgs/by-name/de/dexdump/package.nix
@@ -0,0 +1,22 @@
+{
+  androidenv,
+  stdenv,
+}:
+let
+  buildTools = builtins.head androidenv.androidPkgs.build-tools;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dexdump";
+  version = buildTools.version;
+
+  buildCommand = ''
+    mkdir -p $out/bin
+    ln -s ${buildTools}/libexec/android-sdk/build-tools/${finalAttrs.version}/dexdump \
+    $out/bin/dexdump
+  '';
+
+  meta = {
+    inherit (buildTools.meta) license platforms;
+    description = "Dexdump from Android SDK build-tools";
+  };
+})
