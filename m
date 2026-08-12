From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] flex_2_5_35: enable strictDeps
Date: Wed, 12 Aug 2026 18:42:56 +0000
Message-ID: <552007.patch.e010a0e19d9a@nixpkgs.nixlore.dev>
In-Reply-To: <552007@nixpkgs.nixlore.dev>
References: <552007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552007/commits/e010a0e19d9ae8b3ea21de28306271482cf89111
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/flex/2.5.35.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/parsing/flex/2.5.35.nix b/pkgs/development/tools/parsing/flex/2.5.35.nix
index 0a07916020bd..e47dd49b244b 100644
--- a/pkgs/development/tools/parsing/flex/2.5.35.nix
+++ b/pkgs/development/tools/parsing/flex/2.5.35.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [ m4 ];
 
+  strictDeps = true;
+
   preConfigure = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
     ac_cv_func_malloc_0_nonnull=yes
     ac_cv_func_realloc_0_nonnull=yes
