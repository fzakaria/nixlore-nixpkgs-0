From: "Fijxu" <fijxu@nadeko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shards: 0.19.1 -> 0.20.0
Date: Wed, 30 Sep 2026 23:00:50 +0000
Message-ID: <568808.patch.4682b184c3e8@nixpkgs.nixlore.dev>
In-Reply-To: <568808@nixpkgs.nixlore.dev>
References: <568808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568808/commits/4682b184c3e8c40cfb144801c5e7349de01f644f
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shards/package.nix | 10 +++++++---
 pkgs/by-name/sh/shards/shards.nix  |  8 --------
 2 files changed, 7 insertions(+), 11 deletions(-)
 delete mode 100644 pkgs/by-name/sh/shards/shards.nix

diff --git a/pkgs/by-name/sh/shards/package.nix b/pkgs/by-name/sh/shards/package.nix
index 53b7a1b54c7f..234804654320 100644
--- a/pkgs/by-name/sh/shards/package.nix
+++ b/pkgs/by-name/sh/shards/package.nix
@@ -6,18 +6,22 @@
 
 crystal.buildCrystalPackage rec {
   pname = "shards";
-  version = "0.19.1";
+  version = "0.20.0";
 
   src = fetchFromGitHub {
     owner = "crystal-lang";
     repo = "shards";
     tag = "v${version}";
-    hash = "sha256-LOdI389nVsFXkKPKco1C+O710kBlWImzCvdBBYEsWQQ=";
+    hash = "sha256-Lij5ErYnX7zz/h+XYejLF/TRV4RMa2sG3TXBC0UOh5c=";
   };
 
   # we cannot use `make` or `shards` here as it would introduce a cyclical dependency
   format = "crystal";
-  shardsFile = ./shards.nix;
+  # the shards package only uses one dependency, which is github.com/crystal-lang/crystal-molinillo
+  # but that dependency got vendored into the same crystal-lang/shards repository, so
+  # a `shards.nix` file is no longer needed.
+  # Reference: https://github.com/crystal-lang/shards/pull/663
+  shardsFile = null;
   crystalBinaries.shards.src = "./src/shards.cr";
 
   # tries to execute git which fails spectacularly
diff --git a/pkgs/by-name/sh/shards/shards.nix b/pkgs/by-name/sh/shards/shards.nix
deleted file mode 100644
index 95250acf1945..000000000000
--- a/pkgs/by-name/sh/shards/shards.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{
-  molinillo = {
-    owner = "crystal-lang";
-    repo = "crystal-molinillo";
-    rev = "v0.2.0";
-    sha256 = "0pzi8pbrjn03zgk3kbha2kqqq0crmr8gy98dr05kisafvbghzwnh";
-  };
-}
