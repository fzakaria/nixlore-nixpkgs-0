From: "jack" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/transmisson: use umask from settings
Date: Fri, 25 Jul 2025 09:01:07 +0000
Message-ID: <428268.patch.5b6d12954737@nixpkgs.nixlore.dev>
In-Reply-To: <428268@nixpkgs.nixlore.dev>
References: <428268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428268/commits/5b6d1295473768624a00743597ebb47bd5729914
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/transmission.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
index 8454910654bf..d8805a168dfc 100644
--- a/nixos/modules/services/torrent/transmission.nix
+++ b/nixos/modules/services/torrent/transmission.nix
@@ -387,7 +387,7 @@ in
         RuntimeDirectoryMode = "755";
         # This is for BindPaths= and BindReadOnlyPaths=
         # to allow traversal of directories they create in RootDirectory=.
-        UMask = "0066";
+        UMask = cfg.settings.umask;
         # Using RootDirectory= makes it possible
         # to use the same paths download-dir/incomplete-dir
         # (which appear in user's interfaces) without requiring cfg.user
