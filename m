From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/binfmt: Avoid adding to extra-sandbox-paths with fixBinary
Date: Fri, 27 Feb 2026 05:13:30 +0000
Message-ID: <494593.patch.0de75c61796a@nixpkgs.nixlore.dev>
In-Reply-To: <494593@nixpkgs.nixlore.dev>
References: <494593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494593/commits/0de75c61796a3459ebaa8b97b3e3c19723ed930e
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/binfmt.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
index c9346c33deff..c31245352846 100644
--- a/nixos/modules/system/boot/binfmt.nix
+++ b/nixos/modules/system/boot/binfmt.nix
@@ -262,7 +262,9 @@ in
                 interpreter = mkDefault interpreterReg;
                 fixBinary = mkDefault useStaticEmulator;
                 wrapInterpreterInShell = mkDefault (!config.preserveArgvZero && !config.fixBinary);
-                interpreterSandboxPath = mkDefault (dirOf (dirOf config.interpreter));
+                interpreterSandboxPath = mkDefault (
+                  if config.fixBinary then null else dirOf (dirOf config.interpreter)
+                );
               }
               // (magics.${system} or (throw "Cannot create binfmt registration for system ${system}"))
             );
@@ -276,10 +278,13 @@ in
         let
           ruleFor = system: cfg.registrations.${system};
           hasWrappedRule = lib.any (system: (ruleFor system).wrapInterpreterInShell) cfg.emulatedSystems;
+          allFixBinary = lib.all (system: (ruleFor system).fixBinary) cfg.emulatedSystems;
         in
-        [ "/run/binfmt" ]
+        lib.optional (!allFixBinary) "/run/binfmt"
         ++ lib.optional hasWrappedRule "${pkgs.bash}"
-        ++ (map (system: (ruleFor system).interpreterSandboxPath) cfg.emulatedSystems);
+        ++ lib.filter (x: x != null) (
+          map (system: (ruleFor system).interpreterSandboxPath) cfg.emulatedSystems
+        );
     };
 
     environment.etc."binfmt.d/nixos.conf".source = builtins.toFile "binfmt_nixos.conf" (
