From: "aszlig" <aszlig@nix.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: Use types.lines for testScript
Date: Wed, 12 Aug 2026 23:14:45 +0000
Message-ID: <552059.patch.7c7e795df1d9@nixpkgs.nixlore.dev>
In-Reply-To: <552059@nixpkgs.nixlore.dev>
References: <552059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552059/commits/7c7e795df1d9804a9d3a66246352e110ce3b0047
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I usually write extensive test modules and more often than not, I want
to use something like this:

  testScript = lib.mkBefore ''
    ... some common initialisation ...
  '';

Unfortunately, the type of testScript is types.str, so right now I'm
working around this using ugly things like this:

  options.testScript = lib.mkOption {
    type = let
      newType = types.either types.lines (types.functionTo types.lines);
    in newType // {
      typeMerge = lib.const newType;
    };
  };

While this results in roughly the same (using types.lines instead of
types.str), I should not have to do this downstream, so hereby let's
make it types.lines.

Signed-off-by: aszlig <aszlig@nix.build>
---
 nixos/lib/testing/testScript.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/testing/testScript.nix b/nixos/lib/testing/testScript.nix
index e9da13d20c75..2ba9b682d3cb 100644
--- a/nixos/lib/testing/testScript.nix
+++ b/nixos/lib/testing/testScript.nix
@@ -8,12 +8,12 @@ testModuleArgs@{
 }:
 let
   inherit (lib) mkOption types;
-  inherit (types) either str functionTo;
+  inherit (types) either lines functionTo;
 in
 {
   options = {
     testScript = mkOption {
-      type = either str (functionTo str);
+      type = either lines (functionTo lines);
       apply =
         v:
         if lib.isFunction v then
@@ -27,7 +27,7 @@ in
       '';
     };
     testScriptString = mkOption {
-      type = str;
+      type = lines;
       readOnly = true;
       internal = true;
     };
