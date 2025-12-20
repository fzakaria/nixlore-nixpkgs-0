From: "Diego" <diego@strebel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prmers: add update-script
Date: Sat, 20 Dec 2025 18:05:07 +0000
Message-ID: <472773.patch.bdb19fe2e04c@nixpkgs.nixlore.dev>
In-Reply-To: <472773@nixpkgs.nixlore.dev>
References: <472773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472773/commits/bdb19fe2e04cd48845513c8b3931b69718ddd1f7
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prmers/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pr/prmers/package.nix b/pkgs/by-name/pr/prmers/package.nix
index d412b811d699..f65034217c82 100644
--- a/pkgs/by-name/pr/prmers/package.nix
+++ b/pkgs/by-name/pr/prmers/package.nix
@@ -7,6 +7,7 @@
   opencl-headers,
   stdenv,
   versionCheckHook,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -44,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   versionCheckProgramArg = "-v";
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
+
   meta = {
     description = "GPU-accelerated Mersenne primality testing";
     longDescription = ''
