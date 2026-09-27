From: "AI-George AI-Shammas" <ai-georgyo@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] ocamlPackages.ocsigen_server: refer to the dev output of dependencies
Date: Sun, 27 Sep 2026 07:22:36 +0000
Message-ID: <567354.patch.02ba6e10fbc7@nixpkgs.nixlore.dev>
In-Reply-To: <567354@nixpkgs.nixlore.dev>
References: <567354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567354/commits/02ba6e10fbc736f4bb81659a15da833858cd4d61
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stub libraries of the dependencies may live in their dev output.

Co-Authored-By: Claude Opus 5.5 (1M context) <noreply@anthropic.com>
---
 pkgs/development/ocaml-modules/ocsigen-server/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ocsigen-server/default.nix b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
index 1d53de47f70e..00e551084e13 100644
--- a/pkgs/development/ocaml-modules/ocsigen-server/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
@@ -30,7 +30,7 @@
 }:
 
 let
-  mkpath = p: "${p}/lib/ocaml/${ocaml.version}/site-lib/stublibs";
+  mkpath = p: "${lib.getDev p}/lib/ocaml/${ocaml.version}/site-lib/stublibs";
 in
 
 let
