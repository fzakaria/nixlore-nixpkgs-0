From: =?utf-8?q?Linnea_Gr=C3=A4f?= <nea@nea.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: disable reexec when using --store-path
Date: Mon, 28 Sep 2026 13:13:58 +0000
Message-ID: <567871.patch.fe6025c60910@nixpkgs.nixlore.dev>
In-Reply-To: <567871@nixpkgs.nixlore.dev>
References: <567871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567871/commits/fe6025c60910564b57bb2a4e2c8bb8a0e84395be
X-GitHub-Login: lineargraph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using a --store-path there is no underlying nixos configuration
expression which can be queried for a new nixos-rebuild version to
reexec to. This leads to issues where a command like:

```
sudo $(nix-build -A nixos-rebuild-ng .)/bin/nixos-rebuild switch \
  --store-path $(nix-build -A config.system.build.toplevel /etc/my/flake)
```

will fail, requiring to be ran as

```
sudo $(nix-build -A nixos-rebuild-ng .)/bin/nixos-rebuild switch \
  --store-path $(nix-build -A config.system.build.toplevel /etc/my/flake) \
  --no-reexec
```

After this patch, this option will be set by default, enabling more
intuitive use of nixos-rebuild, especially considering the very cryptic
error message when building without underlying config expressions.
---
 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 8e9d6b6bf34d..4cf52e0d5f97 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -352,6 +352,8 @@ def parse_args(
         if args.flake is None:
             # Disable flake auto-detection since we're using a pre-built store path
             args.flake = False
+        # When using a store-path, there is no way to find the attribute for a newer nixos-rebuild
+        args.no_reexec = True
 
     return args, grouped_nix_args
 
