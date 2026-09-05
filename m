From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] pcre2: `__structuredAttrs`, `strictDeps`, `enableParallelBuilding`
Date: Sat, 05 Sep 2026 15:24:01 +0000
Message-ID: <560233.patch.7f0dc0dd94db@nixpkgs.nixlore.dev>
In-Reply-To: <560233@nixpkgs.nixlore.dev>
References: <560233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560233/commits/7f0dc0dd94dbafb11badbb4584d8be72285910e7
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix store make-content-addressed` gives the same output
before and after this change.

(cherry picked from commit 5985f549584a93f543f141d5b22187091ce06c75)
---
 pkgs/by-name/pc/pcre2/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pc/pcre2/package.nix b/pkgs/by-name/pc/pcre2/package.nix
index adc39c056563..743423530dd3 100644
--- a/pkgs/by-name/pc/pcre2/package.nix
+++ b/pkgs/by-name/pc/pcre2/package.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-R/6MmUYSUNQviebo/a66naBXhV0G63/AjZygP9CNe8c=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+  enableParallelBuilding = true;
+
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
 
   configureFlags = [
