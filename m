From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/69] luaPackages.luaossl: mark broken for lua 5.5
Date: Sun, 10 May 2026 23:09:49 +0000
Message-ID: <518877.patch.1fb6f3dd7bc1@nixpkgs.nixlore.dev>
In-Reply-To: <518877@nixpkgs.nixlore.dev>
References: <518877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518877/commits/1fb6f3dd7bc19f3ec1fe22119b1168f0aeb55d81
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 4022df1b5342..ec2553a8a6ce 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -693,6 +693,11 @@ in
     env = old.env // {
       NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types"; # for gcc15
     };
+
+    meta = (old.meta or { }) // {
+      # https://github.com/wahern/luaossl/pull/221
+      broken = luaAtLeast "5.5";
+    };
   });
 
   luaposix = prev.luaposix.overrideAttrs (old: {
