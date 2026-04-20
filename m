From: =?utf-8?q?Christopher_Fred=C3=A9n?= <christopher.freden@zenseact.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kakoune: 2025.06.03 -> 2026.04.12
Date: Mon, 20 Apr 2026 12:30:04 +0000
Message-ID: <511727.patch.3553e2402bb8@nixpkgs.nixlore.dev>
In-Reply-To: <511727@nixpkgs.nixlore.dev>
References: <511727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511727/commits/3553e2402bb86f2cc6ec51f4a6d9776c32b5b02e
X-GitHub-Login: icetan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/kakoune/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/kakoune/default.nix b/pkgs/applications/editors/kakoune/default.nix
index edf2820fadda..0c6aba2cfa38 100644
--- a/pkgs/applications/editors/kakoune/default.nix
+++ b/pkgs/applications/editors/kakoune/default.nix
@@ -2,16 +2,17 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kakoune-unwrapped";
-  version = "2025.06.03";
+  version = "2026.04.12";
   src = fetchFromGitHub {
     repo = "kakoune";
     owner = "mawww";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-AJvh6NVFpbPsyzfeii/5muE+i4TwfxhwhDVgMLYOJCM=";
+    hash = "sha256-m8q1+TooDREbQD848ciHxeHwMajmlmhAhCqGmdbThIU=";
   };
 
   makeFlags = [
@@ -42,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s --relative "$autoload_target" autoload
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=v(.*)" ];
+  };
+
   meta = {
     homepage = "http://kakoune.org/";
     description = "Vim inspired text editor";
