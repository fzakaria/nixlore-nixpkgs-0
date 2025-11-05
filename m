From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ci/treefmt: disable biome settings validation
Date: Wed, 05 Nov 2025 11:17:47 +0000
Message-ID: <458791.patch.ef3dca70a6da@nixpkgs.nixlore.dev>
In-Reply-To: <458791@nixpkgs.nixlore.dev>
References: <458791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458791/commits/ef3dca70a6da8be42331291039043b5c84d3e438
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The treefmt-nix `biome.settings` validation uses inputs that are liable
to hash mismatch.

See https://github.com/numtide/treefmt-nix/pull/430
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
