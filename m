From: "Elec3137" <elec3137+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-rebuild-ng: add warning on upgrading channels on flake system
Date: Thu, 09 Apr 2026 00:04:31 +0000
Message-ID: <508121.patch.a8367a7971f5@nixpkgs.nixlore.dev>
In-Reply-To: <508121@nixpkgs.nixlore.dev>
References: <508121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508121/commits/a8367a7971f53507a5dfc3975f623a635c001557
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index b5d927c51a3c..71480548fb50 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -342,6 +342,9 @@ def execute(argv: list[str]) -> None:
     build_attr = BuildAttr.from_arg(args.attr, args.file)
     flake = Flake.from_arg(args.flake, target_host)
 
+    if flake and (args.upgrade or args.upgrade_all):
+        logger.warning("'--upgrade(-all)' flag has no effect for flake-based systems")
+
     if can_run and not flake and not args.store_path:
         services.write_version_suffix(grouped_nix_args)
 
