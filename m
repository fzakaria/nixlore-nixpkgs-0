From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/27] build-support/portable-services: remove assertMsg usage
Date: Tue, 26 May 2026 18:28:43 +0000
Message-ID: <524535.patch.4ea187a7835b@nixpkgs.nixlore.dev>
In-Reply-To: <524535@nixpkgs.nixlore.dev>
References: <524535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524535/commits/4ea187a7835b3f049f8b4c49f8ab3893f3ee369d
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/portable-service/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/portable-service/default.nix b/pkgs/build-support/portable-service/default.nix
index 48237af5370f..c0baecb7b767 100644
--- a/pkgs/build-support/portable-service/default.nix
+++ b/pkgs/build-support/portable-service/default.nix
@@ -87,9 +87,9 @@ let
     };
 in
 
-assert lib.assertMsg (lib.all (
-  u: lib.hasPrefix pname u.name
-) units) "Unit names must be prefixed with the service name";
+assert
+  lib.all (u: lib.hasPrefix pname u.name) units
+  || throw "Unit names must be prefixed with the service name";
 
 stdenv.mkDerivation {
   pname = "${pname}-img";
