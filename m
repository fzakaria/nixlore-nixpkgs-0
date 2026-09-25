From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixos/virtualisation/containers: add shortnames option
Date: Fri, 25 Sep 2026 16:09:55 +0000
Message-ID: <566901.patch.00c50cd2197e@nixpkgs.nixlore.dev>
In-Reply-To: <566901@nixpkgs.nixlore.dev>
References: <566901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566901/commits/00c50cd2197e2aa14617d7a9011424a029c4796e
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index a949639b3c67..41d609b6380b 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -85,6 +85,15 @@ in
       description = "Enable the OCI seccomp BPF hook";
     };
 
+    shortnames.enable = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Enable the usage of a collection of common aliases for fully qualified images.
+        See https://github.com/containers/shortnames.
+      '';
+    };
+
     containersConf = mkOptions "containers.conf";
     storage = mkOptions "storage.conf";
 
@@ -196,6 +205,9 @@ in
             else
               "${pkgs.skopeo.policy}/default-policy.json";
         }
+        (lib.mkIf cfg.shortnames.enable {
+          "containers/registries.conf.d/000-shortnames.conf".source = pkgs.containers-shortnames.shortnames;
+        })
       ];
     };
 }
