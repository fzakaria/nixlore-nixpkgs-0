From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] haskellPackages.dotenv: allow data-default-class-0.2.0.0
Date: Thu, 31 Jul 2025 10:48:56 +0000
Message-ID: <429810.patch.2a999490532a@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/2a999490532ab41257605fa888893098be291d8b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 16f9dfef9e68..2dcb7713f6bb 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -821,6 +821,10 @@ with haskellLib;
   # https://github.com/lierdakil/pandoc-crossref/issues/478
   pandoc-crossref = doJailbreak super.pandoc-crossref;
 
+  # Too strict upper bound on data-default-class (< 0.2)
+  # https://github.com/stackbuilders/dotenv-hs/issues/203
+  dotenv = doJailbreak super.dotenv;
+
   # 2022-01-29: Tests require package to be in ghc-db.
   aeson-schemas = dontCheck super.aeson-schemas;
 
