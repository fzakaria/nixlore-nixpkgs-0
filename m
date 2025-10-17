From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mir: 2.22.2 -> 2.23.0
Date: Fri, 17 Oct 2025 19:49:36 +0000
Message-ID: <453028.patch.af0f607f1cad@nixpkgs.nixlore.dev>
In-Reply-To: <453028@nixpkgs.nixlore.dev>
References: <453028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453028/commits/af0f607f1cad50b45c99d97834fd8db9efac9bec
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mir/common.nix  | 3 +++
 pkgs/servers/mir/default.nix | 4 ++--
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mir/common.nix b/pkgs/servers/mir/common.nix
index ce14d98b2c8d..944242dceed3 100644
--- a/pkgs/servers/mir/common.nix
+++ b/pkgs/servers/mir/common.nix
@@ -149,6 +149,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (lib.strings.versionAtLeast version "2.22.0") [
     mesa.llvmpipeHook
+  ]
+  ++ lib.optionals (lib.strings.versionAtLeast version "2.23.0") [
+    xwayland
   ];
 
   checkInputs = [
diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
index afbe51c40186..bf354a75dd68 100644
--- a/pkgs/servers/mir/default.nix
+++ b/pkgs/servers/mir/default.nix
@@ -5,8 +5,8 @@ let
 in
 {
   mir = common {
-    version = "2.22.2";
-    hash = "sha256-AZUdj/ctBeBa3BUnmaC6NdyCO0XXBx5xMG7zPoh6ARc=";
+    version = "2.23.0";
+    hash = "sha256-Sib2dxNDxyJCJwxuP8TVphdZvnkrn+8/t7cnEjfXIsw=";
   };
 
   mir_2_15 = common {
