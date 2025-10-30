From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] ddcutil-service: init at 1.0.14
Date: Thu, 30 Oct 2025 16:14:19 +0000
Message-ID: <457031.patch.44abfc6fbf78@nixpkgs.nixlore.dev>
In-Reply-To: <457031@nixpkgs.nixlore.dev>
References: <457031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457031/commits/44abfc6fbf78df3ba959e2fc1771f41c70dd8e63
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/digitaltrails/ddcutil-service
---
 pkgs/by-name/dd/ddcutil-service/package.nix | 46 +++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/dd/ddcutil-service/package.nix

diff --git a/pkgs/by-name/dd/ddcutil-service/package.nix b/pkgs/by-name/dd/ddcutil-service/package.nix
new file mode 100644
index 000000000000..497ddc511397
--- /dev/null
+++ b/pkgs/by-name/dd/ddcutil-service/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  pkg-config,
+
+  # buildInputs
+  glib,
+  ddcutil,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ddcutil-service";
+  version = "1.0.14";
+
+  src = fetchFromGitHub {
+    owner = "digitaltrails";
+    repo = "ddcutil-service";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-IZ6s9z0zxMZT7qd+yuQJGLnKc1WISIvhJlIGsM/Dw3w=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+    ddcutil
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  meta = {
+    description = "A Dbus ddcutil server for control of DDC Monitors/VDUs";
+    homepage = "https://github.com/digitaltrails/ddcutil-service";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ doronbehar ];
+    mainProgram = "ddcutil-service";
+    platforms = lib.platforms.linux;
+  };
+})
