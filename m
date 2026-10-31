From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.{pcre-light,regex-pcre}: mark broken
Date: Sat, 31 Oct 2026 19:37:34 +0000
Message-ID: <581507.patch.e438b7ac3fff@nixpkgs.nixlore.dev>
In-Reply-To: <581507@nixpkgs.nixlore.dev>
References: <581507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581507/commits/e438b7ac3fffa4986f351943f0a15aada1bc27db
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both still depend on EOL pcre.
---
 .../haskell-modules/configuration-hackage2nix/broken.yaml     | 2 ++
 pkgs/development/haskell-modules/hackage-packages.nix         | 4 ++++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 0d9646e8727c..e2123c87eb37 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -4725,6 +4725,7 @@ broken-packages:
   - pcf-font-embed # failure in job https://hydra.nixos.org/build/233246806 at 2023-09-02
   - pcgen # failure in job https://hydra.nixos.org/build/233195356 at 2023-09-02
   - PCLT # failure in job https://hydra.nixos.org/build/233246845 at 2023-09-02
+  - pcre-light # depends on pcre, which has been dropped from Nixpkgs
   - pcre-light-extra # failure in job https://hydra.nixos.org/build/233194585 at 2023-09-02
   - pcubature # failure in job https://hydra.nixos.org/build/253698476 at 2024-03-31
   - pdf-slave-template # failure in job https://hydra.nixos.org/build/233217870 at 2023-09-02
@@ -5336,6 +5337,7 @@ broken-packages:
   - regex-do # failure in job https://hydra.nixos.org/build/307521538 at 2025-09-19
   - regex-generator # failure in job https://hydra.nixos.org/build/233239502 at 2023-09-02
   - regex-parsec # failure in job https://hydra.nixos.org/build/233223781 at 2023-09-02
+  - regex-pcre # depends on pcre, which has been dropped from Nixpkgs
   - regex-posix-unittest # failure in job https://hydra.nixos.org/build/233249685 at 2023-09-02
   - regex-tdfa-pipes # failure in job https://hydra.nixos.org/build/233247416 at 2023-09-02
   - regex-tdfa-quasiquoter # failure in job https://hydra.nixos.org/build/233234166 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 2d197da74b19..031aa97c1b65 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -527571,6 +527571,8 @@ self: {
       ];
       description = "Portable regex library for Perl 5 compatible regular expressions";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { pcre = null; };
 
@@ -587495,6 +587497,8 @@ self: {
       libraryPkgconfigDepends = [ pcre ];
       description = "PCRE Backend for \"Text.Regex\" (regex-base)";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { pcre = null; };
 
