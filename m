From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "qtcreator: add missing gtk3 gsettings-schemas"
Date: Sun, 21 Sep 2025 07:07:01 +0000
Message-ID: <444873.patch.278035e75fcc@nixpkgs.nixlore.dev>
In-Reply-To: <444873@nixpkgs.nixlore.dev>
References: <444873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444873/commits/278035e75fcc624c289ab292858c01d4b760352e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5a539047436644a0301ea70ac997dec0ed5b26f4)
---
 pkgs/development/tools/qtcreator/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
index 9fbf47370cc0..32e976b0cc3e 100644
--- a/pkgs/development/tools/qtcreator/default.nix
+++ b/pkgs/development/tools/qtcreator/default.nix
@@ -27,7 +27,6 @@
   rustc-demangle,
   elfutils,
   perf,
-  gtk3,
 }:
 
 stdenv.mkDerivation rec {
@@ -86,7 +85,6 @@ stdenv.mkDerivation rec {
 
   qtWrapperArgs = [
     "--set-default PERFPROFILER_PARSER_FILEPATH ${lib.getBin perf}/bin"
-    "--suffix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}"
   ];
 
   meta = with lib; {
