From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ci/treefmt: disable biome settings validation
Date: Wed, 05 Nov 2025 18:55:47 +0000
Message-ID: <458899.patch.739d1539f87e@nixpkgs.nixlore.dev>
In-Reply-To: <458899@nixpkgs.nixlore.dev>
References: <458899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458899/commits/739d1539f87ed3463117c008e569ca84f30920b7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The treefmt-nix `biome.settings` validation uses inputs that are liable
to hash mismatch.

See https://github.com/numtide/treefmt-nix/pull/430

(cherry picked from commit ef3dca70a6da8be42331291039043b5c84d3e438)
---
 ci/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/ci/default.nix b/ci/default.nix
index 972c679a1492..5f22dc47ed60 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -49,6 +49,8 @@ let
 
         programs.biome = {
           enable = true;
+          # Disable settings validation because its inputs are liable to hash mismatch
+          validate.enable = false;
           settings.formatter = {
             useEditorconfig = true;
           };
