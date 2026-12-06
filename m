From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixosTests.meilisearch: use containers
Date: Sun, 06 Dec 2026 01:06:05 +0000
Message-ID: <598155.patch.70b29f14fa86@nixpkgs.nixlore.dev>
In-Reply-To: <598155@nixpkgs.nixlore.dev>
References: <598155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598155/commits/70b29f14fa864ea63495eed669bd64ea8504e582
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduce test overheads and closure sizes by running the meilisearch test
in a container rather than a fully-fledged VM.

While we're here, also make sure the correct `pkgs` argument is used for
building the containers, so the containers run packages for their own
architectures rather than the host's.
---
 nixos/tests/meilisearch.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/meilisearch.nix b/nixos/tests/meilisearch.nix
index ea7959a22619..992a141ff928 100644
--- a/nixos/tests/meilisearch.nix
+++ b/nixos/tests/meilisearch.nix
@@ -1,4 +1,4 @@
-{ pkgs, lib, ... }:
+{ pkgs, ... }:
 let
   listenAddress = "127.0.0.1";
   listenPort = 7700;
@@ -13,8 +13,8 @@ in
 {
   name = "meilisearch";
 
-  nodes.machine =
-    { ... }:
+  containers.machine =
+    { pkgs, ... }:
     {
       environment.systemPackages = with pkgs; [
         curl
