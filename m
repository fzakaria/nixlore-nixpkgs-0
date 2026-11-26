From: "Jules Aguillon" <jules@j3s.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.ocamlformat_0_30_0: init
Date: Thu, 26 Nov 2026 18:41:11 +0000
Message-ID: <593759.patch.d93a4f3ac35d@nixpkgs.nixlore.dev>
In-Reply-To: <593759@nixpkgs.nixlore.dev>
References: <593759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593759/commits/d93a4f3ac35d4a3e9b9a0d544dda1a9c6e9a169e
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocamlformat/generic.nix | 3 ++-
 pkgs/top-level/all-packages.nix                        | 1 +
 pkgs/top-level/ocaml-packages.nix                      | 1 +
 3 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ocamlformat/generic.nix b/pkgs/development/ocaml-modules/ocamlformat/generic.nix
index 12b27c5b1809..852a58597fc6 100644
--- a/pkgs/development/ocaml-modules/ocamlformat/generic.nix
+++ b/pkgs/development/ocaml-modules/ocamlformat/generic.nix
@@ -2,7 +2,7 @@
   lib,
   ocaml,
   fetchurl,
-  version ? if lib.versionAtLeast ocaml.version "4.14" then "0.29.0" else "0.28.1",
+  version ? if lib.versionAtLeast ocaml.version "4.14" then "0.30.0" else "0.28.1",
   astring,
   base,
   camlp-streams,
@@ -52,6 +52,7 @@ rec {
         "0.27.0" = "sha256-3b9ITAdtCPmUAO6Et5DsIx9cj8vV0zJKZADVOI6EbRU=";
         "0.28.1" = "sha256-cL2gN9C+2WHtkb21GYsu7vVCREdQqLAV2AzLlLP/Qfs=";
         "0.29.0" = "sha256-2sd/CpV654K7S4abB7mAOocqNPjB6uiQG0LSG2I8nbU=";
+        "0.30.0" = "sha256-WGpcwvSqWUnSBZGJ6y3SXTUF/JIk9LB7mUyoGexkDeQ=";
       }
       ."${version}";
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7aff3bab81ca..e53cd6b911cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3638,6 +3638,7 @@ with pkgs;
     ocamlformat # latest version
     ocamlformat_0_28_1
     ocamlformat_0_29_0
+    ocamlformat_0_30_0
     ;
 
   inherit (ocamlPackages) odig;
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index ca798883e256..94aaaf87288f 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1552,6 +1552,7 @@ let
         ocamlformat_0_27_0 = ocamlformat.override { version = "0.27.0"; };
         ocamlformat_0_28_1 = ocamlformat.override { version = "0.28.1"; };
         ocamlformat_0_29_0 = ocamlformat.override { version = "0.29.0"; };
+        ocamlformat_0_30_0 = ocamlformat.override { version = "0.30.0"; };
 
         ocamlformat = callPackage ../development/ocaml-modules/ocamlformat/ocamlformat.nix { };
 
