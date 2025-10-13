From: "Bryan Richter" <b@chreekat.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/weechat: Drop user home directory configuration"
Date: Mon, 13 Oct 2025 06:05:35 +0000
Message-ID: <451570.patch.56d6e4a01be7@nixpkgs.nixlore.dev>
In-Reply-To: <451570@nixpkgs.nixlore.dev>
References: <451570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451570/commits/56d6e4a01be7eeaa98c65e47de46dbc8c36858e4
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e66ee6f45f1ce59a07a5fc88f2c95bb3dc06a01a.

Fixes #390443
---
 nixos/modules/services/misc/weechat.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
index 9c975336315a..f4607cf3fa8c 100644
--- a/nixos/modules/services/misc/weechat.nix
+++ b/nixos/modules/services/misc/weechat.nix
@@ -48,7 +48,9 @@ in
     users = {
       groups.weechat = { };
       users.weechat = {
+        createHome = true;
         group = "weechat";
+        home = cfg.root;
         isSystemUser = true;
       };
     };
