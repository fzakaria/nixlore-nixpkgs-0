From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] haskellPackages.pipes-aeson: vendor patch from opened pr
Date: Fri, 02 Jan 2026 22:16:04 +0000
Message-ID: <476389.patch.b8fa8c5cb4ad@nixpkgs.nixlore.dev>
In-Reply-To: <476389@nixpkgs.nixlore.dev>
References: <476389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476389/commits/b8fa8c5cb4ad834c135515318278ba14e9eed514
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  |  6 +----
 ...elax-lower-bound-on-attoparsec-aeson.patch | 22 +++++++++++++++++++
 2 files changed, 23 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/pipes-aeson-relax-lower-bound-on-attoparsec-aeson.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 03bb0c0e9b63..0c01fb74b39c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1899,11 +1899,7 @@ with haskellLib;
   ];
 
   # https://github.com/k0001/pipes-aeson/pull/21
-  pipes-aeson = appendPatch (fetchpatch {
-    url = "https://github.com/k0001/pipes-aeson/commit/08c25865ef557b41d7e4a783f52e655d2a193e18.patch";
-    relative = "pipes-aeson";
-    sha256 = "sha256-kFV6CcwKdMq+qSgyc+eIApnaycq5A++pEEVr2A9xvts=";
-  }) super.pipes-aeson;
+  pipes-aeson = appendPatch ./patches/pipes-aeson-relax-lower-bound-on-attoparsec-aeson.patch super.pipes-aeson;
 
   moto-postgresql = appendPatches [
     # https://gitlab.com/k0001/moto/-/merge_requests/3
diff --git a/pkgs/development/haskell-modules/patches/pipes-aeson-relax-lower-bound-on-attoparsec-aeson.patch b/pkgs/development/haskell-modules/patches/pipes-aeson-relax-lower-bound-on-attoparsec-aeson.patch
new file mode 100644
index 000000000000..cbbb390a9324
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/pipes-aeson-relax-lower-bound-on-attoparsec-aeson.patch
@@ -0,0 +1,22 @@
+From 08c25865ef557b41d7e4a783f52e655d2a193e18 Mon Sep 17 00:00:00 2001
+From: Alexandre Esteves <alexfmpe@proton.me>
+Date: Sun, 21 Jul 2024 14:20:52 +0100
+Subject: [PATCH] Relax lower bound on attoparsec-aeson
+
+---
+ pipes-aeson/pipes-aeson.cabal | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pipes-aeson/pipes-aeson.cabal b/pipes-aeson/pipes-aeson.cabal
+index 4c3dabd..5cc3a82 100644
+--- a/pipes-aeson/pipes-aeson.cabal
++++ b/pipes-aeson/pipes-aeson.cabal
+@@ -32,7 +32,7 @@ library
+   build-depends:
+       aeson            (>=0.6.1)
+     , attoparsec       (>=0.10)
+-    , attoparsec-aeson (>=2.2)
++    , attoparsec-aeson (>=2.1 && <2.3)
+     , base             (>=4.5 && <5.0)
+     , pipes            (>=4.1)
+     , pipes-attoparsec (>=0.5)
