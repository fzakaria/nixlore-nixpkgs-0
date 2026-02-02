From: "Johannes Bornhold" <johannes@bornhold.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/timekpr: use dynamic GID instead of hardcoded 2000
Date: Mon, 02 Feb 2026 09:28:34 +0000
Message-ID: <486209.patch.a42df7c4bbc0@nixpkgs.nixlore.dev>
In-Reply-To: <486209@nixpkgs.nixlore.dev>
References: <486209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486209/commits/a42df7c4bbc0e947be970c35ce76f57deefd1102
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hardcoded GIDs can conflict with other services or user-defined groups.
Let NixOS assign a dynamic GID from the available pool instead.
---
 nixos/modules/services/security/timekpr.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/security/timekpr.nix b/nixos/modules/services/security/timekpr.nix
index cbf7866ea2b9..5085c84908f0 100644
--- a/nixos/modules/services/security/timekpr.nix
+++ b/nixos/modules/services/security/timekpr.nix
@@ -31,7 +31,6 @@ in
 
   config = lib.mkIf cfg.enable {
     users.groups.timekpr = {
-      gid = 2000;
       members = cfg.adminUsers;
     };
 
