From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] haskellPackages.optparse-applicative: jailbreak to allow QC >= 2.17
Date: Sat, 21 Nov 2026 12:31:28 +0000
Message-ID: <591265.patch.e50b8a1220fc@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/e50b8a1220fc7e616c4b1e7b2bc46eecba6ace6d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2741cf5b0f84..d5a153a85bbb 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2884,6 +2884,10 @@ with haskellLib;
     sha256 = "sha256-0yN22zv8ndc8YJnv+/fiWnFJasrbPgmAPPOrRhfddDw";
   }) super.optparse-generic;
 
+  # Allow QuickCheck >= 2.17
+  # https://github.com/pcapriotti/optparse-applicative/issues/530
+  optparse-applicative = doJailbreak super.optparse-applicative;
+
   # Tests require docker
   testcontainers = dontCheck super.testcontainers;
 
