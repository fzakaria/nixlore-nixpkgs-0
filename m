From: "Reese" <r3es3y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] nixos-rebuild-ng: prevent Man for opening
Date: Sat, 18 Jul 2026 17:07:25 +0000
Message-ID: <543276.patch.af30e6b4b12e@nixpkgs.nixlore.dev>
In-Reply-To: <543276@nixpkgs.nixlore.dev>
References: <543276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543276/commits/af30e6b4b12e1e671337af0f52b3827bbeae8634
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py     | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index db0fe7a4ec5c..ce5dd41514fb 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -240,7 +240,7 @@ def parse_args(
         }
     )
 
-    if args.help or args.action is None:
+    if args.help:
         if WITH_SHELL_FILES:
             r = run(["man", "8", EXECUTABLE], check=False)
             parser.exit(r.returncode)
@@ -248,6 +248,12 @@ def parse_args(
             parser.print_help()
             parser.exit()
 
+    if args.action is None and len(sys.argv) > 1:
+      parser.error(f"No valid subcommand (Eg: nixos-rebuild switch). Type {parser.prog} --help for more information")
+
+    if args.action is None:
+      parser.error(f"No valid args or subcommands. Type {parser.prog} --help for more information")
+
     def parser_warn(msg: str) -> None:
         print(f"{parser.prog}: warning: {msg}", file=sys.stderr)
 
