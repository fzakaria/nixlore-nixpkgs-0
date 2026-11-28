From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magma: modernize
Date: Sat, 28 Nov 2026 22:20:52 +0000
Message-ID: <594748.patch.f51606326769@nixpkgs.nixlore.dev>
In-Reply-To: <594748@nixpkgs.nixlore.dev>
References: <594748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594748/commits/f516063267695e4db2b4f81bf6ac31bb8391b7de
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ma/magma/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ma/magma/package.nix b/pkgs/by-name/ma/magma/package.nix
index aa60342d79d0..9e7265e4d0a4 100644
--- a/pkgs/by-name/ma/magma/package.nix
+++ b/pkgs/by-name/ma/magma/package.nix
@@ -118,6 +118,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "magma";
   version = "2.9.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "icl-utk-edu";
     repo = "magma";
@@ -181,6 +184,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
     perl # for make generate
+    python3 # for make generate
     gfortran
   ]
   ++ lists.optionals cudaSupport [
