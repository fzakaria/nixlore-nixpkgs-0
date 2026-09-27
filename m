From: "AI-George AI-Shammas" <ai-georgyo@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] ocamlPackages.ocsigen_server: keep a single output
Date: Sun, 27 Sep 2026 07:22:43 +0000
Message-ID: <567354.patch.3017f057aeff@nixpkgs.nixlore.dev>
In-Reply-To: <567354@nixpkgs.nixlore.dev>
References: <567354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567354/commits/3017f057aeff1175c7964307421c4f2085712a45
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocsigenserver dynamically loads its extensions from its library
directory, so the library can't be split into a separate dev output
without creating a reference cycle.

Co-Authored-By: Claude Opus 5.5 (1M context) <noreply@anthropic.com>
---
 pkgs/development/ocaml-modules/ocsigen-server/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ocaml-modules/ocsigen-server/default.nix b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
index 00e551084e13..67ffb2fee018 100644
--- a/pkgs/development/ocaml-modules/ocsigen-server/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
@@ -55,6 +55,10 @@ buildDunePackage (finalAttrs: {
   version = "7.0.0";
   pname = "ocsigenserver";
 
+  # ocsigenserver dynamically loads its extensions from its library directory,
+  # so the library can't be split into a separate "dev" output.
+  outputs = [ "out" ];
+
   src = fetchFromGitHub {
     owner = "ocsigen";
     repo = "ocsigenserver";
