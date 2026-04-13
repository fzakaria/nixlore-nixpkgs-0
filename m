From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openbox: enable strictDeps
Date: Mon, 13 Apr 2026 11:36:01 +0000
Message-ID: <509530.patch.93a23a8ad3a8@nixpkgs.nixlore.dev>
In-Reply-To: <509530@nixpkgs.nixlore.dev>
References: <509530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509530/commits/93a23a8ad3a8f6e247844220bc218328e4948a27
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbox/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/openbox/package.nix b/pkgs/by-name/op/openbox/package.nix
index 53d55665ae0f..2ba2907bada7 100644
--- a/pkgs/by-name/op/openbox/package.nix
+++ b/pkgs/by-name/op/openbox/package.nix
@@ -15,6 +15,7 @@
   libsm,
   imlib2,
   pango,
+  bashNonInteractive,
   libstartup_notification,
   makeWrapper,
 }:
@@ -27,10 +28,12 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     pkg-config
     makeWrapper
+    python3
     python3.pkgs.wrapPython
   ];
 
   buildInputs = [
+    bashNonInteractive
     libxml2
     libxinerama
     libxcursor
@@ -47,6 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
     imlib2
   ];
 
+  strictDeps = true;
+
   pythonPath = with python3.pkgs; [
     pyxdg
   ];
