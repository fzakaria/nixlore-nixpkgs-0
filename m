From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sxcs: 1.1.0 -> 1.2.1
Date: Thu, 14 May 2026 19:20:33 +0000
Message-ID: <520176.patch.2b7e2603ad4a@nixpkgs.nixlore.dev>
In-Reply-To: <520176@nixpkgs.nixlore.dev>
References: <520176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520176/commits/2b7e2603ad4a26fa9bd86974ddd1a1ea2b32811e
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sx/sxcs/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sx/sxcs/package.nix b/pkgs/by-name/sx/sxcs/package.nix
index 18373029078f..fc6e2f7ccdb2 100644
--- a/pkgs/by-name/sx/sxcs/package.nix
+++ b/pkgs/by-name/sx/sxcs/package.nix
@@ -4,29 +4,31 @@
   fetchFromCodeberg,
   libxcursor,
   libx11,
+  libxrender,
   installShellFiles,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sxcs";
-  version = "1.1.0";
+  version = "1.2.1";
 
   src = fetchFromCodeberg {
     owner = "NRK";
     repo = "sxcs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rYmbbdZjeLCvGvNocI3+KVU2KBkYvRisayTyScTRay8=";
+    hash = "sha256-7Dz14gARdiHZApT20PGS5pop327XROBeAXeKUeHo7iA=";
   };
 
   buildInputs = [
     libx11
     libxcursor
+    libxrender
   ];
   nativeBuildInputs = [ installShellFiles ];
 
   buildPhase = ''
     runHook preBuild
-    ${stdenv.cc.targetPrefix}cc -o sxcs sxcs.c -O3 -s -l X11 -l Xcursor
+    ${stdenv.cc.targetPrefix}cc -o sxcs sxcs.c -O3 -s -l X11 -l Xcursor -l Xrender
     runHook postBuild
   '';
 
