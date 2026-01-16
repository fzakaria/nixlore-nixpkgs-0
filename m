From: "Carlen White" <WhiterSuburban+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wivrn: allow specifying a config file for wivrn
Date: Fri, 16 Jan 2026 14:25:41 +0000
Message-ID: <480713.patch.c557088b3280@nixpkgs.nixlore.dev>
In-Reply-To: <480713@nixpkgs.nixlore.dev>
References: <480713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480713/commits/c557088b32800cdd799c88f32093b0a4fd9825b9
X-GitHub-Login: WhiteHusky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based off how nixos/modules/services/networking/bind.nix handles
configuration
---
 nixos/modules/services/video/wivrn.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
index 5508a51137c3..72a300f9f10b 100644
--- a/nixos/modules/services/video/wivrn.nix
+++ b/nixos/modules/services/video/wivrn.nix
@@ -147,6 +147,14 @@ in
             }
           '';
         };
+        file = lib.mkOption {
+          type = lib.types.path;
+          default = configFile;
+          defaultText = lib.literalExpression "configFile";
+          description = ''
+            Overridable config file to use for WiVRn. By default, uses a generated file through `config.json`.
+          '';
+        };
       };
     };
   };
