From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/top-level: keep nix flake check catching failed assertions
Date: Fri, 10 Jul 2026 15:27:06 +0000
Message-ID: <540403.patch.cdecdcd37301@nixpkgs.nixlore.dev>
In-Reply-To: <540403@nixpkgs.nixlore.dev>
References: <540403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540403/commits/cdecdcd3730147928afd1a8037c5ea8d847bc098
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we make toplevel its own type, we can make `nix flake check` continue
to check and `nix flake show` fast.
---
 nixos/modules/system/activation/top-level.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index c374e45a66b0..e28154ef4849 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -156,7 +156,24 @@ in
 
     system.build = {
       toplevel = mkOption {
-        type = types.package;
+        type = lib.mkOptionType {
+          name = "nixosToplevel";
+          description = "package";
+          descriptionClass = "noun";
+          # Only check for the existence of `drvPath` and `outPath` so that `nix flake show` is fast
+          check = x: x ? drvPath && x ? outPath;
+          merge =
+            loc: defs:
+            let
+              toplevel = lib.mergeOneOption loc defs;
+            in
+            toplevel
+            // {
+              # Check assertions when something asks about the type (e.g. `nix flake check`),
+              # leaving `name` cheap so that `nix flake show` is fast.
+              type = lib.asserts.checkAssertWarn config.assertions [ ] toplevel.type;
+            };
+        };
         readOnly = true;
         description = ''
           This option contains the store path that typically represents a NixOS system.
