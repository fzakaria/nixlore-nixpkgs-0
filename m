From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/nixos-containers: report host nix options accurately
Date: Tue, 08 Sep 2026 11:16:20 +0000
Message-ID: <561227.patch.a9d3cf39fa64@nixpkgs.nixlore.dev>
In-Reply-To: <561227@nixpkgs.nixlore.dev>
References: <561227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561227/commits/a9d3cf39fa64144982d6a2c66c93b885f45577f0
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/nixos-containers.nix       | 24 ++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 0d63e3d87f64..f044b7036c26 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -996,6 +996,24 @@ in
 
       assertions =
         let
+          # Host Nix config info
+          inherit
+            (rec {
+              disabledOpts = filter (x: !x.value) [
+                options.nix.enable
+                options.nix.daemon.enable
+              ];
+              hostNixSocketEnabled = disabledOpts == [ ];
+              hostNixSocketIsDisabled =
+                if lib.length disabledOpts == 1 then
+                  "host option ${lib.head disabledOpts} is disabled"
+                else
+                  "host options ${lib.concatStringsSep " and " disabledOpts} are disabled";
+            })
+            hostNixSocketEnabled
+            hostNixSocketIsDisabled
+            ;
+
           mapper =
             name:
             { cfg, opt }:
@@ -1007,12 +1025,12 @@ in
             ++
               optional
                 (
-                  opt.config.isDefined
+                  !hostNixSocketEnabled
+                  && opt.config.isDefined
                   && cfg.config.nix.enable
                   && cfg.config.nix.daemon.enable
-                  && !config.nix.daemon.enable
                 )
-                "${options.containers}.${strings.escapeNixIdentifier name} requires a Nix daemon but the host does not provide it, as option ${options.nix.daemon.enable} is disabled";
+                "${options.containers}.${strings.escapeNixIdentifier name} requires a Nix daemon but the host does not provide it, as ${hostNixSocketIsDisabled}";
         in
         (lib.concatMap
           # This could be done in mapper but causes a reformat
