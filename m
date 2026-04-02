From: "Birdee" <85372418+BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.types.submoduleWith: prevent duplication from reimport
Date: Thu, 02 Apr 2026 23:46:35 +0000
Message-ID: <506165.patch.6f4b8b17a07e@nixpkgs.nixlore.dev>
In-Reply-To: <506165@nixpkgs.nixlore.dev>
References: <506165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506165/commits/6f4b8b17a07e24dbfb779b1c4a94fd268d00e4f5
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some niche scenarios could see this module being added twice.

The internal module in lib.modules.evalModules has key set, just in case
that happens.

However these do not, and they set values, leading to conflict errors in
some niche scenarios when people try to export modules used in a
submodule type by use of the moduleType argument
---
 lib/types.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 25286303f11e..87a80a50fc14 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1242,7 +1242,9 @@ rec {
       base = evalModules {
         inherit class specialArgs;
         modules = [
-          {
+          rec {
+            _file = ./types.nix;
+            key = _file;
             # This is a work-around for the fact that some sub-modules,
             # such as the one included in an attribute set, expects an "args"
             # attribute to be given to the sub-module. As the option
@@ -1299,7 +1301,14 @@ rec {
           { loc, defs }:
           let
             configuration = base.extendModules {
-              modules = [ { _module.args.name = last loc; } ] ++ allModules defs;
+              modules = [
+                rec {
+                  _file = ./types.nix;
+                  key = "${_file}:set-name";
+                  _module.args.name = last loc;
+                }
+              ]
+              ++ allModules defs;
               prefix = loc;
             };
           in
