From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/nixos-containers: report assertions correctly
Date: Tue, 08 Sep 2026 11:16:16 +0000
Message-ID: <561227.patch.960f040ac70a@nixpkgs.nixlore.dev>
In-Reply-To: <561227@nixpkgs.nixlore.dev>
References: <561227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561227/commits/960f040ac70aae39735bec1f1494a58ddc8f6b6a
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It used to report

    error: expected a set but found a string: "<the actual message>"
---
 nixos/modules/virtualisation/nixos-containers.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index b5469188e81d..28ad44da2145 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -1011,7 +1011,14 @@ in
                 )
                 "${options.containers}.${strings.escapeNixIdentifier name} requires a Nix daemon but the host does not provided it, as option ${options.nix.daemon.enable} is disabled";
         in
-        mkMerge (lib.attrValues (lib.modules.mapAttrsOfSubmodule mapper options.containers));
+        (lib.concatMap
+          # This could be done in mapper but causes a reformat
+          (map (msg: {
+            assertion = false;
+            message = msg;
+          }))
+          (lib.attrValues (lib.modules.mapAttrsOfSubmodule mapper options.containers))
+        );
     }
 
     (mkIf (config.boot.enableContainers) (
