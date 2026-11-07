From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mparser-pcre: drop
Date: Sat, 07 Nov 2026 18:10:31 +0000
Message-ID: <584615.patch.3e8e6e3a1d2c@nixpkgs.nixlore.dev>
In-Reply-To: <584615@nixpkgs.nixlore.dev>
References: <584615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584615/commits/3e8e6e3a1d2c3e9f17f46f0c65e03528b6f8d52b
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mparser/pcre.nix            | 20 -------------------
 pkgs/top-level/ocaml-packages.nix             |  2 --
 2 files changed, 22 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/mparser/pcre.nix

diff --git a/pkgs/development/ocaml-modules/mparser/pcre.nix b/pkgs/development/ocaml-modules/mparser/pcre.nix
deleted file mode 100644
index 5b9c15797dc1..000000000000
--- a/pkgs/development/ocaml-modules/mparser/pcre.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{
-  buildDunePackage,
-  ocaml_pcre,
-  mparser,
-}:
-
-buildDunePackage {
-  pname = "mparser-pcre";
-
-  inherit (mparser) src version;
-
-  propagatedBuildInputs = [
-    ocaml_pcre
-    mparser
-  ];
-
-  meta = mparser.meta // {
-    description = "PCRE-based regular expressions";
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 1e0a48041d8c..e7a6b034200d 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1429,8 +1429,6 @@ let
 
         mparser = callPackage ../development/ocaml-modules/mparser { };
 
-        mparser-pcre = callPackage ../development/ocaml-modules/mparser/pcre.nix { };
-
         mparser-re = callPackage ../development/ocaml-modules/mparser/re.nix { };
 
         msgpck = callPackage ../development/ocaml-modules/msgpck { };
