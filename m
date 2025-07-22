From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/doc/modular-services: run nixfmt on code blocks
Date: Tue, 22 Jul 2025 14:23:40 +0000
Message-ID: <427460.patch.fed181fac11b@nixpkgs.nixlore.dev>
In-Reply-To: <427460@nixpkgs.nixlore.dev>
References: <427460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427460/commits/fed181fac11b376fc242c4805b91d852902fbc35
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/modular-services.md | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/development/modular-services.md b/nixos/doc/manual/development/modular-services.md
index eadead5c4a40..c34871f7725f 100644
--- a/nixos/doc/manual/development/modular-services.md
+++ b/nixos/doc/manual/development/modular-services.md
@@ -45,11 +45,18 @@ So note that the default value of `system.services.<name>` is not a complete ser
 It is possible to write service modules that are portable. This is done by either avoiding the `systemd` option tree, or by defining process-manager-specific definitions in an optional way:
 
 ```nix
-{ config, options, lib, ... }: {
+{
+  config,
+  options,
+  lib,
+  ...
+}:
+{
   _class = "service";
   config = {
     process.argv = [ (lib.getExe config.foo.program) ];
-  } // lib.optionalAttrs (options?systemd) {
+  }
+  // lib.optionalAttrs (options ? systemd) {
     # ... systemd-specific definitions ...
   };
 }
