From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages: fix eval due to dune output changes
Date: Fri, 06 Nov 2026 18:20:08 +0000
Message-ID: <584115.patch.551cfb905acf@nixpkgs.nixlore.dev>
In-Reply-To: <584115@nixpkgs.nixlore.dev>
References: <584115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584115/commits/551cfb905acf95c46b288f3d658d0d71d8d80d8f
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since https://github.com/NixOS/nixpkgs/pull/567406 is on staging-next,
these outputs no longer existed. some changes on master using these
outputs has resulted in a "semantic merge conflict".
---
 pkgs/development/ocaml-modules/console/default.nix | 2 +-
 pkgs/development/ocaml-modules/console/eio.nix     | 2 +-
 pkgs/development/ocaml-modules/k7/default.nix      | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/console/default.nix b/pkgs/development/ocaml-modules/console/default.nix
index e97d4a47403a..4a1528e8a1d3 100644
--- a/pkgs/development/ocaml-modules/console/default.nix
+++ b/pkgs/development/ocaml-modules/console/default.nix
@@ -44,7 +44,7 @@ buildDunePackage (finalAttrs: {
 
   nativeCheckInputs = [
     k7
-    (mdx.override { inherit logs; }).bin
+    (mdx.override { inherit logs; })
   ];
 
   checkInputs = [
diff --git a/pkgs/development/ocaml-modules/console/eio.nix b/pkgs/development/ocaml-modules/console/eio.nix
index 29e7cb5fe45b..a03602aa73fd 100644
--- a/pkgs/development/ocaml-modules/console/eio.nix
+++ b/pkgs/development/ocaml-modules/console/eio.nix
@@ -42,7 +42,7 @@ buildDunePackage {
 
   nativeCheckInputs = [
     k7
-    (mdx.override { inherit logs; }).bin
+    (mdx.override { inherit logs; })
   ];
 
   checkInputs = [
diff --git a/pkgs/development/ocaml-modules/k7/default.nix b/pkgs/development/ocaml-modules/k7/default.nix
index a7b7ca2794a1..be724ad6da74 100644
--- a/pkgs/development/ocaml-modules/k7/default.nix
+++ b/pkgs/development/ocaml-modules/k7/default.nix
@@ -54,7 +54,7 @@ buildDunePackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    (mdx.override { inherit logs; }).bin
+    (mdx.override { inherit logs; })
   ];
 
   checkInputs = [
