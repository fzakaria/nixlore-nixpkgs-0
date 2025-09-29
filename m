From: "Luminar Leaf" <80571430+LuminarLeaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: nix-search-tv add necessary env variable for build to succeed
Date: Mon, 29 Sep 2025 21:31:03 +0000
Message-ID: <447307.patch.bd2672fb4eab@nixpkgs.nixlore.dev>
In-Reply-To: <447307@nixpkgs.nixlore.dev>
References: <447307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447307/commits/bd2672fb4eabb5a2e1403db19a861d3dc6a0f7c6
X-GitHub-Login: LuminarLeaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/3timeslazy/nix-search-tv/blob/5bcc012b9f6ae069c984e994f85eb7976b4d58a3/flake.nix#L67
---
 pkgs/by-name/ni/nix-search-tv/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/nix-search-tv/package.nix b/pkgs/by-name/ni/nix-search-tv/package.nix
index 658f2cd68353..1a2c29b39aec 100644
--- a/pkgs/by-name/ni/nix-search-tv/package.nix
+++ b/pkgs/by-name/ni/nix-search-tv/package.nix
@@ -20,6 +20,8 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/nix-search-tv" ];
 
+  env.GOEXPERIMENT = "jsonv2";
+
   ldflags = [
     "-s"
     "-w"
