From: "David Wolff" <nixpkgs@dav.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subfont: pin nodejs to version 22
Date: Wed, 07 Jan 2026 05:35:10 +0000
Message-ID: <477638.patch.6dc8843743c9@nixpkgs.nixlore.dev>
In-Reply-To: <477638@nixpkgs.nixlore.dev>
References: <477638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477638/commits/6dc8843743c94c3e0f0e71751e24ccad5bc01678
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build failure. Later versions cause issues
with the lock file on `npm ci`.
---
 pkgs/by-name/su/subfont/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/su/subfont/package.nix b/pkgs/by-name/su/subfont/package.nix
index 58eafd3ed739..1032f8db3599 100644
--- a/pkgs/by-name/su/subfont/package.nix
+++ b/pkgs/by-name/su/subfont/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildNpmPackage,
+  nodejs_22,
   fetchurl,
   testers,
 }:
@@ -16,6 +17,8 @@ in
 buildNpmPackage (finalAttrs: {
   inherit pname version src;
 
+  nodejs = nodejs_22;
+
   npmDepsHash = "sha256-vqsm8/1I1HFo9IZdOqGQ/qFEyLTYY5uwtsnp1PJfPIk=";
 
   postPatch = ''
