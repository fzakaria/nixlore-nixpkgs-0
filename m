From: "Reese" <r3es3y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos-rebuild-ng: Validate Once
Date: Tue, 07 Jul 2026 14:14:12 +0000
Message-ID: <539282.patch.99178dc67f86@nixpkgs.nixlore.dev>
In-Reply-To: <539282@nixpkgs.nixlore.dev>
References: <539282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539282/commits/99178dc67f8634a4c7f541c26bd3f8db005d853f
X-GitHub-Login: R33S3Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py        | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index ce5dd41514fb..4bca0cc03678 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -248,11 +248,8 @@ def parse_args(
             parser.print_help()
             parser.exit()
 
-    if args.action is None and len(sys.argv) > 1:
-      parser.error(f"No valid subcommand (Eg: nixos-rebuild switch). Type {parser.prog} --help for more information")
-
     if args.action is None:
-      parser.error(f"No valid args or subcommands. Type {parser.prog} --help for more information")
+      parser.error(f"No valid subcommands. Type {parser.prog} --help for more information")
 
     def parser_warn(msg: str) -> None:
         print(f"{parser.prog}: warning: {msg}", file=sys.stderr)
