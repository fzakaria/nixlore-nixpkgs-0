From: "Lyndon Sanche" <lsanche@lyndeno.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/regreet: Disable client side decorations by default
Date: Sun, 11 Jan 2026 00:37:27 +0000
Message-ID: <478883.patch.13726c5d312e@nixpkgs.nixlore.dev>
In-Reply-To: <478883@nixpkgs.nixlore.dev>
References: <478883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478883/commits/13726c5d312eef8b62f6234f5b0c330046468ec7
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Client side decorations started appearing for me by default. Add the
`-d` flag to `cageArgs` so that these decorations do not appear.
---
 nixos/modules/programs/regreet.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
index b48ba26c3270..151ad3a623ca 100644
--- a/nixos/modules/programs/regreet.nix
+++ b/nixos/modules/programs/regreet.nix
@@ -40,9 +40,12 @@ in
 
     cageArgs = lib.mkOption {
       type = lib.types.listOf lib.types.str;
-      default = [ "-s" ];
+      default = [
+        "-s"
+        "-d"
+      ];
       example = lib.literalExpression ''
-        [ "-s" "-m" "last" ]
+        [ "-s" "-d" "-m" "last" ]
       '';
       description = ''
         Additional arguments to be passed to
