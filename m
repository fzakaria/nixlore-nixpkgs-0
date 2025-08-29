From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wasynth: use finalAttrs
Date: Fri, 29 Aug 2025 13:22:29 +0000
Message-ID: <438259.patch.c61b8d51a610@nixpkgs.nixlore.dev>
In-Reply-To: <438259@nixpkgs.nixlore.dev>
References: <438259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438259/commits/c61b8d51a61004c0956fe15aa33b110a0e972727
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasynth/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wa/wasynth/package.nix b/pkgs/by-name/wa/wasynth/package.nix
index 78599a29debe..fad7daa3a029 100644
--- a/pkgs/by-name/wa/wasynth/package.nix
+++ b/pkgs/by-name/wa/wasynth/package.nix
@@ -5,15 +5,15 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wasynth";
   version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "Rerumu";
     repo = "Wasynth";
-    rev = "v${version}";
-    sha256 = "sha256-0Gtqet6KKLtooh9cU2R/top142AeT+uIxFwe1dPTvAU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0Gtqet6KKLtooh9cU2R/top142AeT+uIxFwe1dPTvAU=";
   };
 
   # A lock file isn't provided, so it must be added manually.
@@ -45,4 +45,4 @@ rustPlatform.buildRustPackage rec {
     license = with licenses; [ gpl3Only ];
     maintainers = with maintainers; [ wackbyte ];
   };
-}
+})
