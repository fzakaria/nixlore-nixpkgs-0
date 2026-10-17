From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.janeStreet: delete unreferenced source file
Date: Sat, 17 Oct 2026 21:27:34 +0000
Message-ID: <575404.patch.2382536c2343@nixpkgs.nixlore.dev>
In-Reply-To: <575404@nixpkgs.nixlore.dev>
References: <575404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575404/commits/2382536c234333b9a29aa4953ce252934e49b432
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../janestreet/janePackage_0_12.nix           | 36 -------------------
 1 file changed, 36 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/janestreet/janePackage_0_12.nix

diff --git a/pkgs/development/ocaml-modules/janestreet/janePackage_0_12.nix b/pkgs/development/ocaml-modules/janestreet/janePackage_0_12.nix
deleted file mode 100644
index df87457f4951..000000000000
--- a/pkgs/development/ocaml-modules/janestreet/janePackage_0_12.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildDunePackage,
-  defaultVersion ? "0.12.0",
-}:
-
-{
-  pname,
-  version ? defaultVersion,
-  duneVersion ? "3",
-  hash,
-  ...
-}@args:
-
-buildDunePackage (
-  args
-  // {
-    inherit version duneVersion;
-
-    minimalOCamlVersion = "4.07";
-
-    src = fetchFromGitHub {
-      owner = "janestreet";
-      repo = pname;
-      rev = "v${version}";
-      sha256 = hash;
-    };
-
-    meta = {
-      license = lib.licenses.mit;
-      homepage = "https://github.com/janestreet/${pname}";
-    }
-    // args.meta;
-  }
-)
