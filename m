From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/searx: switch to containers
Date: Thu, 17 Sep 2026 14:44:16 +0000
Message-ID: <564242.patch.7490d59f9b93@nixpkgs.nixlore.dev>
In-Reply-To: <564242@nixpkgs.nixlore.dev>
References: <564242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564242/commits/7490d59f9b932e84c42fff6b22f13189bebd92d1
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/searx.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/searx.nix b/nixos/tests/searx.nix
index 29f1c2c33041..ad2563f7f600 100644
--- a/nixos/tests/searx.nix
+++ b/nixos/tests/searx.nix
@@ -7,7 +7,7 @@
     name = "searx-basic";
     meta.maintainers = pkgs.searxng.meta.maintainers;
 
-    nodes.machine = {
+    containers.machine = {
       services.searx = {
         enable = true;
         environmentFile = pkgs.writeText "secrets" ''
@@ -61,7 +61,7 @@
     name = "searx-fancy";
     meta.maintainers = pkgs.searxng.meta.maintainers;
 
-    nodes.fancy =
+    containers.fancy =
       { config, lib, ... }:
       {
         services.searx = {
