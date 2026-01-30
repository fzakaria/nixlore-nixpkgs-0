From: "Tim Van Baak" <tim.vanbaak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/immich-public-proxy: increase test vm memory
Date: Fri, 30 Jan 2026 03:59:09 +0000
Message-ID: <485226.patch.04cfa146f210@nixpkgs.nixlore.dev>
In-Reply-To: <485226@nixpkgs.nixlore.dev>
References: <485226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485226/commits/04cfa146f210f36f5d1b935d20ad0a5eb5bddce2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 627434d798988f0bde8ae1536b376dd8c09fd3f8)
---
 nixos/tests/web-apps/immich-public-proxy.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/web-apps/immich-public-proxy.nix b/nixos/tests/web-apps/immich-public-proxy.nix
index 1516156223ce..7f627e14404c 100644
--- a/nixos/tests/web-apps/immich-public-proxy.nix
+++ b/nixos/tests/web-apps/immich-public-proxy.nix
@@ -5,6 +5,7 @@
   nodes.machine =
     { pkgs, ... }@args:
     {
+      virtualisation.memorySize = 2048; # test hits OOM with default 1024
       environment.systemPackages = [
         pkgs.imagemagick
         pkgs.immich-cli
