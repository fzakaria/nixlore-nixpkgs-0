From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] config.nix: document `packageOverrides` and `perlPackageOverrides`
Date: Thu, 23 Apr 2026 10:30:48 +0000
Message-ID: <512740.patch.0082b352051b@nixpkgs.nixlore.dev>
In-Reply-To: <512740@nixpkgs.nixlore.dev>
References: <512740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512740/commits/0082b352051bfd4a221bbda69bc583647c1c6f39
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are handled in the NixOS modules for `nixpkgs.config` as special merges; add them here.
---
 pkgs/top-level/config.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index e58ef07ca41f..03cf2579d79e 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -431,6 +431,22 @@ let
         Please read https://www.visualstudio.com/license-terms/mt644918/ and enable this config if you accept.
       '';
     };
+
+    packageOverrides = mkOption {
+      type = types.functionTo types.attrs;
+      default = pkgs: { };
+      description = ''
+        A function to replace or add packages in `pkgs` expects an attrset to be returned when called.
+      '';
+    };
+
+    perlPackageOverrides = mkOption {
+      type = types.functionTo types.attrs;
+      default = pkgs: { };
+      description = ''
+        The same as `packageOverrides` but for packages in the perl package set.
+      '';
+    };
   };
 
 in
