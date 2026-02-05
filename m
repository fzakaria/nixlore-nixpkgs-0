From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scope-lite: explicitly use pname, version
Date: Thu, 05 Feb 2026 16:58:34 +0000
Message-ID: <487349.patch.e3bd20dfa571@nixpkgs.nixlore.dev>
In-Reply-To: <487349@nixpkgs.nixlore.dev>
References: <487349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487349/commits/e3bd20dfa57176695b2d2dcd526a0ba861fc3357
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sc/scope-lite/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sc/scope-lite/package.nix b/pkgs/by-name/sc/scope-lite/package.nix
index 130c5704ecab..de3b08056081 100644
--- a/pkgs/by-name/sc/scope-lite/package.nix
+++ b/pkgs/by-name/sc/scope-lite/package.nix
@@ -4,16 +4,15 @@
   fetchFromGitHub,
   lib,
 }:
-let
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "scope-lite";
   version = "0.2.0";
-in
-stdenv.mkDerivation {
-  name = "scope-lite-${version}";
 
   src = fetchFromGitHub {
     owner = "martinmoene";
     repo = "scope-lite";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-/Vu3blgyEOQRFqhQjuT/6ukV0iWA0TdPrLnt2Z/gd6E=";
   };
 
@@ -26,4 +25,4 @@ stdenv.mkDerivation {
     homepage = "https://github.com/martinmoene/scope-lite";
     platforms = lib.platforms.all;
   };
-}
+})
