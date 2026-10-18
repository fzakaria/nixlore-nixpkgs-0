From: "Nathan Henrie" <nate@n8henrie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: resolve symlinks in store path
Date: Sun, 18 Oct 2026 18:21:54 +0000
Message-ID: <575694.patch.28097f5b95ba@nixpkgs.nixlore.dev>
In-Reply-To: <575694@nixpkgs.nixlore.dev>
References: <575694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575694/commits/28097f5b95ba2cc7e9563bcf6d9faf957c997ed5
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently when provided `--store-path ./result`, python cleans up
`./result` to `result` which is then interpreted as a derivation and
fails.

Fixes https://github.com/NixOS/nixpkgs/issues/575690

Assisted by ChatGPT 6.0 Astra
---
 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
index 1195b20599bf..3e69d8c9cdac 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
@@ -305,7 +305,7 @@ def build_and_activate_system(
     )
 
     if args.store_path:
-        path_to_config = Path(args.store_path)
+        path_to_config = Path(args.store_path).resolve()
         nix.copy_closure(
             path_to_config,
             to_host=target_host,
