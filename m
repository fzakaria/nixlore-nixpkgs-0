From: "FrdrCkII" <FrdrCkII@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emptty: drop libx11 dependency and add x11Support option
Date: Thu, 02 Jul 2026 14:18:10 +0000
Message-ID: <537820.patch.847c4ebc8efb@nixpkgs.nixlore.dev>
In-Reply-To: <537820@nixpkgs.nixlore.dev>
References: <537820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537820/commits/847c4ebc8efb76737752a47d563d1d55f486a1fc
X-GitHub-Login: FrdrCkII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emptty/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/em/emptty/package.nix b/pkgs/by-name/em/emptty/package.nix
index 5f63898830a3..f6847f142269 100644
--- a/pkgs/by-name/em/emptty/package.nix
+++ b/pkgs/by-name/em/emptty/package.nix
@@ -2,9 +2,12 @@
   buildGoModule,
   fetchFromGitHub,
   lib,
-  libx11,
   pam,
   stdenv,
+  util-linux,
+  x11Support ? true,
+  xauth,
+  xorg-server,
 }:
 
 buildGoModule (finalAttrs: {
@@ -20,11 +23,17 @@ buildGoModule (finalAttrs: {
 
   buildInputs = [
     pam
-    libx11
   ];
 
   vendorHash = "sha256-PLyemAUcCz9H7+nAxftki3G7rQoEeyPzY3YUEj2RFn4=";
 
+  postPatch = lib.optionalString x11Support ''
+    substituteInPlace src/session_xorg.go \
+      --replace-fail '/usr/bin/mcookie' '${lib.getExe' util-linux "mcookie"}' \
+      --replace-fail '/usr/bin/xauth' '${lib.getExe xauth}' \
+      --replace-fail '/usr/bin/Xorg' '${lib.getExe' xorg-server "Xorg"}'
+  '';
+
   meta = {
     description = "Dead simple CLI Display Manager on TTY";
     homepage = "https://github.com/tvrzna/emptty";
