From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iptstate: 2.2.7 -> 2.3.0
Date: Tue, 24 Nov 2026 08:16:03 +0000
Message-ID: <592476.patch.8b0c3baaba0d@nixpkgs.nixlore.dev>
In-Reply-To: <592476@nixpkgs.nixlore.dev>
References: <592476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592476/commits/8b0c3baaba0dae22219400e7b034a02fbdcb700b
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/ip/iptstate/package.nix | 31 ++++++++++++++++++++--------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ip/iptstate/package.nix b/pkgs/by-name/ip/iptstate/package.nix
index b8726135c9b8..a03cdd6da817 100644
--- a/pkgs/by-name/ip/iptstate/package.nix
+++ b/pkgs/by-name/ip/iptstate/package.nix
@@ -1,36 +1,49 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   libnetfilter_conntrack,
   ncurses,
+  pkg-config,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iptstate";
-  version = "2.2.7";
+  version = "2.3.0";
 
-  src = fetchurl {
-    url = "https://github.com/jaymzh/iptstate/releases/download/v${finalAttrs.version}/iptstate-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-iW3wYCiFRWomMfeV1jT8ITEeUF+MkQNI5jEoYPIJeVU=";
+  src = fetchFromGitHub {
+    owner = "jaymzh";
+    repo = "iptstate";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lur2YM4w/K5lgCpIBmV69r8iv/1XJ8eEJB3Fpw7j0B8=";
   };
 
+  nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [
     libnetfilter_conntrack
     ncurses
   ];
 
+  installPhase = ''
+    install -m755 -D iptstate $out/bin/iptstate
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Conntrack top like tool";
     mainProgram = "iptstate";
     homepage = "https://github.com/jaymzh/iptstate";
+    changelog = "https://github.com/jaymzh/iptstate/blob/v${finalAttrs.version}/CHANGELOG.md";
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ kamadorueda ];
     downloadPage = "https://github.com/jaymzh/iptstate/releases";
     license = lib.licenses.zlib;
   };
-
-  installPhase = ''
-    install -m755 -D iptstate $out/bin/iptstate
-  '';
 })
