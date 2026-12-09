From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bridge-utils: enable strictDeps, enable structuredAttrs, modernize
Date: Wed, 09 Dec 2026 23:01:24 +0000
Message-ID: <600078.patch.232b05ff5d4a@nixpkgs.nixlore.dev>
In-Reply-To: <600078@nixpkgs.nixlore.dev>
References: <600078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600078/commits/232b05ff5d4a5aab868bb0579e579e64ec0aed76
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/bridge-utils/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/bridge-utils/package.nix b/pkgs/by-name/br/bridge-utils/package.nix
index 88f15cf799f1..20ce02cd73d6 100644
--- a/pkgs/by-name/br/bridge-utils/package.nix
+++ b/pkgs/by-name/br/bridge-utils/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://kernel.org/pub/linux/utils/net/bridge-utils/bridge-utils-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-ph2L5PGhQFxgyO841UTwwYwFszubB+W0sxAzU2Fl5g4=";
+    hash = "sha256-ph2L5PGhQFxgyO841UTwwYwFszubB+W0sxAzU2Fl5g4=";
   };
 
   patches = [
@@ -27,11 +27,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  strictDeps = true;
+
   outputs = [
     "out"
     "man"
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Userspace tool to configure linux bridges (deprecated in favour or iproute2)";
     mainProgram = "brctl";
