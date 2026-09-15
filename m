From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] haskell.packages.ghc914.optparse-generic: apply bound patches
Date: Tue, 15 Sep 2026 14:04:49 +0000
Message-ID: <563594.patch.3ed2c7e78758@nixpkgs.nixlore.dev>
In-Reply-To: <563594@nixpkgs.nixlore.dev>
References: <563594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563594/commits/3ed2c7e787588ffd1c23abab800b3e9c966dbd8b
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 0a64d18e0100..e52d3f01ff8b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2802,6 +2802,12 @@ with haskellLib;
     doJailbreak
   ];
 
+  optparse-generic = appendPatch (fetchpatch {
+    name = "bump-bounds.patch";
+    url = "https://github.com/Gabriella439/optparse-generic/commit/e59394937d43b09cf612e7bac67a390b94215b40.patch";
+    sha256 = "sha256-0yN22zv8ndc8YJnv+/fiWnFJasrbPgmAPPOrRhfddDw";
+  }) super.optparse-generic;
+
   # Tests require docker
   testcontainers = dontCheck super.testcontainers;
 
