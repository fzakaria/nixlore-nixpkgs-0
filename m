From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/27] ocamlPackages.ocsigen_server: keep a single output
Date: Sun, 27 Sep 2026 09:38:05 +0000
Message-ID: <567406.patch.7bcb249ef121@nixpkgs.nixlore.dev>
In-Reply-To: <567406@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406/commits/7bcb249ef121fde1549a91caac1ea1f37c140c3c
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocsigenserver dynamically loads its extensions from its library
directory, so the library can't be split into a separate dev output
without creating a reference cycle.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: AI-George AI-Shammas <ai-georgyo@shamm.as>
---
 pkgs/development/ocaml-modules/ocsigen-server/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ocaml-modules/ocsigen-server/default.nix b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
index 2d2edce52f37..fc5fb6a73aa2 100644
--- a/pkgs/development/ocaml-modules/ocsigen-server/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
@@ -53,6 +53,10 @@ buildDunePackage (finalAttrs: {
   version = "7.0.0";
   pname = "ocsigenserver";
 
+  # ocsigenserver dynamically loads its extensions from its library directory,
+  # so the library can't be split into a separate "dev" output.
+  outputs = [ "out" ];
+
   src = fetchFromGitHub {
     owner = "ocsigen";
     repo = "ocsigenserver";
