From: "Ilija Tovilo" <ilija.tovilo@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: Specify PHP_BUILD_PROVIDER "nix"
Date: Mon, 30 Nov 2026 19:36:14 +0000
Message-ID: <595750.patch.972f013d887e@nixpkgs.nixlore.dev>
In-Reply-To: <595750@nixpkgs.nixlore.dev>
References: <595750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595750/commits/972f013d887ea7f27a923fd2175a4e83c86260dc
X-GitHub-Login: iluuu1994
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gives php/pie and other 3rd party libraries a rough idea of how PHP
was installed, and allows us to provide better error messages. This
changes was adopted in most Linux distros.
---
 pkgs/development/interpreters/php/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 6f00169e38f4..a921e789452d 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -260,6 +260,7 @@ let
 
           env = {
             CXXFLAGS = lib.optionalString stdenv.cc.isClang "-std=c++11";
+            PHP_BUILD_PROVIDER = "nix";
             SKIP_PERF_SENSITIVE = 1;
           };
 
