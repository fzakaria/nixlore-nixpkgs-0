From: "Vegard Bieker Matthey" <VegardMatthey@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/printers: add passwordFile and usernameFile option
Date: Mon, 28 Sep 2026 14:50:08 +0000
Message-ID: <567896.patch.f289efe7c42b@nixpkgs.nixlore.dev>
In-Reply-To: <567896@nixpkgs.nixlore.dev>
References: <567896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567896/commits/f289efe7c42b62eebdd6743fb3e4e77003a03b0f
X-GitHub-Login: Ar4m1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/printers.nix | 51 ++++++++++++++++++++++++++---
 1 file changed, 47 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
index 7af7db9e3630..4b1b126048e5 100644
--- a/nixos/modules/hardware/printers.nix
+++ b/nixos/modules/hardware/printers.nix
@@ -8,7 +8,6 @@ let
   cfg = config.hardware.printers;
 
   inherit (lib)
-    concatLines
     escapeShellArg
     mkOption
     ;
@@ -168,6 +167,18 @@ in
                   {command}`lpoptions [-p printername] -l` shows supported PPD options for the given printer.
                 '';
               };
+              usernameFile = lib.mkOption {
+                type = lib.types.nullOr lib.types.externalPath;
+                example = "/run/secrets/supersecretusername.txt";
+                default = null;
+                description = "Path to file with username used for auth.";
+              };
+              passwordFile = lib.mkOption {
+                type = lib.types.nullOr lib.types.externalPath;
+                example = "/run/secrets/supersecretpassword.txt";
+                default = null;
+                description = "Path to file with password used for auth.";
+              };
             };
           }
         );
@@ -262,6 +273,20 @@ in
           '';
         }
       )
+      {
+        assertion = lib.any (p: (p.passwordFile != null -> p.usernameFile != null)) cfg.ensurePrinters;
+        message = ''
+          If password path is set, username path also needs to be set.
+          You can set this with `hardware.printers.ensurePrinters.<name>.usernameFile`
+        '';
+      }
+      {
+        assertion = lib.any (p: (p.usernameFile != null -> p.passwordFile != null)) cfg.ensurePrinters;
+        message = ''
+          If username path is set, password path also needs to be set.
+          You can set this with `hardware.printers.ensurePrinters.<name>.passwordFile`
+        '';
+      }
     ]
     ++ map (class: {
       assertion = cfg.ensureClasses.${class}.printers != [ ] || cfg.ensureClasses.${class}.classes != [ ];
@@ -316,11 +341,23 @@ in
                 "d"
                 "p"
                 "x"
+                "passwordFile"
+                "usernameFile"
+                "v"
               ];
             in
-            ''
+            (
+              if args.passwordFile != null && args.usernameFile != null then
+                ''
+                  username=$(${lib.getExe' pkgs.coreutils "cat"} ${args.usernameFile})
+                  password=$(${lib.getExe' pkgs.coreutils "cat"} ${args.passwordFile})
+                ''
+              else
+                ""
+            )
+            + ''
               # shellcheck disable=SC2016
-              lpadmin ${toLpadminArgs argsDpx} ${toLpadminArgs argsWoDpx}
+              lpadmin ${toLpadminArgs argsDpx} ${toLpadminArgs argsWoDpx} -v "${args.v}"
             '';
 
         in
@@ -330,12 +367,18 @@ in
             p:
             lpadmin {
               p = p.name;
-              v = p.deviceUri;
+              v =
+                if p.usernameFile == null && p.passwordFile == null then
+                  p.deviceUri
+                else
+                  (builtins.replaceStrings [ "://" ] [ "://$username:$password@" ] p.deviceUri);
               m = p.model;
               L = p.location;
               D = p.description;
               o = lib.mapAttrsToList (name: value: "${name}=${value}") p.ppdOptions;
               E = true;
+              usernameFile = p.usernameFile;
+              passwordFile = p.passwordFile;
             }
           ) cfg.ensurePrinters}
 
