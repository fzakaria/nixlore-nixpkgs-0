From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/image/repart: copy store paths that are symlinks as symlinks
Date: Wed, 18 Nov 2026 02:36:59 +0000
Message-ID: <589731.patch.3faab5a0947d@nixpkgs.nixlore.dev>
In-Reply-To: <589731@nixpkgs.nixlore.dev>
References: <589731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589731/commits/3faab5a0947d104c9f8648faa1cc2552b97fc41a
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-repart's CopyFiles= follows a symlink source, so the image held
a copy of the target instead of the link, and
`nix-store --verify --check-contents` failed.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/modules/image/amend-repart-definitions.py | 14 ++++++++++++++
 nixos/tests/ec2-image.nix                       |  5 ++++-
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/image/amend-repart-definitions.py b/nixos/modules/image/amend-repart-definitions.py
index be8a207726fd..e184932613af 100644
--- a/nixos/modules/image/amend-repart-definitions.py
+++ b/nixos/modules/image/amend-repart-definitions.py
@@ -13,6 +13,7 @@ files using the same mechanism.
 """
 
 import json
+import os
 import shutil
 import sys
 from pathlib import Path
@@ -45,6 +46,10 @@ def add_closure_to_definition(
     if not closure:
         return
 
+    # CopyFiles= follows a symlink source, so put symlink store paths in a
+    # directory and copy that instead.
+    symlinks = Path(f"{definition.stem}-store-symlinks").absolute()
+
     copy_files_lines: list[str] = []
     with open(closure, "r") as f:
         for line in f:
@@ -52,6 +57,11 @@ def add_closure_to_definition(
                 continue
 
             source = Path(line.strip())
+            if source.is_symlink():
+                symlinks.mkdir(exist_ok=True)
+                (symlinks / source.name).symlink_to(os.readlink(source))
+                continue
+
             option = f"CopyFiles={source}"
             if nix_store_prefix:
                 target = nix_store_prefix / source.relative_to("/nix/store/")
@@ -59,6 +69,10 @@ def add_closure_to_definition(
 
             copy_files_lines.append(f"{option}\n")
 
+    if symlinks.exists():
+        store_dir = nix_store_prefix or "/nix/store"
+        copy_files_lines.append(f"CopyFiles={symlinks}:{store_dir}\n")
+
     with open(definition, "a") as f:
         f.writelines(copy_files_lines)
 
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index 715df37ef1f9..286b8b517aba 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -64,6 +64,9 @@ let
 
   image = "${imageCfg.system.build.amazonImage}/${imageCfg.image.fileName}";
 
+  # Hashing the store takes a while, so one variant covers it.
+  verifyFlags = lib.optionalString (bootMode == "uefi") " --check-contents";
+
 in
 {
   _module.args.bootMode = lib.mkDefault null;
@@ -311,7 +314,7 @@ in
 
           with subtest("Store paths and profiles"):
               machine.succeed("nix-store --check-validity ${imageCfg.system.build.toplevel}")
-              machine.succeed("nix-store --verify")
+              machine.succeed("nix-store --verify${verifyFlags}")
               machine.succeed("test $(readlink -f /nix/var/nix/profiles/system) = ${imageCfg.system.build.toplevel}")
               machine.fail("test -e /nix/var/nix/profiles/system-2-link")
               ${lib.optionalString imageCfg.nix.channel.enable ''
