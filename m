From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixosTests.bittorrent: use `hostPkgs`
Date: Mon, 27 Oct 2025 02:00:41 +0000
Message-ID: <456060.patch.5c30dd39c434@nixpkgs.nixlore.dev>
In-Reply-To: <456060@nixpkgs.nixlore.dev>
References: <456060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456060/commits/5c30dd39c434bdd2eda69464493c33c289b9565e
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/bittorrent.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/bittorrent.nix b/nixos/tests/bittorrent.nix
index 812238b222b4..cf7b977223d4 100644
--- a/nixos/tests/bittorrent.nix
+++ b/nixos/tests/bittorrent.nix
@@ -6,12 +6,12 @@
 # which only works if the first client successfully uses the UPnP-IGD
 # protocol to poke a hole in the NAT.
 
-{ pkgs, ... }:
+{ lib, hostPkgs, ... }:
 
 let
 
   # Some random file to serve.
-  file = pkgs.hello.src;
+  file = hostPkgs.hello.src;
 
   internalRouterAddress = "192.168.3.1";
   internalClient1Address = "192.168.3.2";
@@ -37,7 +37,7 @@ in
 
 {
   name = "bittorrent";
-  meta = with pkgs.lib.maintainers; {
+  meta = with lib.maintainers; {
     maintainers = [
       rob
       bobvanderlinden
