From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] irrd: fix build
Date: Sun, 08 Mar 2026 17:47:40 +0000
Message-ID: <497968.patch.5c6d0eefa9e4@nixpkgs.nixlore.dev>
In-Reply-To: <497968@nixpkgs.nixlore.dev>
References: <497968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497968/commits/5c6d0eefa9e4c352d868c743df61cd5889d0dc9e
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new ariadne version 0.29+ removed functions used by irrd
---
 pkgs/by-name/ir/irrd/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ir/irrd/package.nix b/pkgs/by-name/ir/irrd/package.nix
index 97b464f8f068..e0e1ba0cf06f 100644
--- a/pkgs/by-name/ir/irrd/package.nix
+++ b/pkgs/by-name/ir/irrd/package.nix
@@ -47,6 +47,18 @@ let
         doCheck = false;
       });
 
+      # ariadne 0.29+ is missing 'convert_kwargs_to_snake_case'
+      ariadne = prev.ariadne.overridePythonAttrs (oldAttrs: rec {
+        version = "0.28.0";
+        src = fetchPypi {
+          inherit (oldAttrs) pname;
+          inherit version;
+          hash = "sha256-gW66L7djPo4nHjd/UN18IPYFo956wzSqM+p1AZF/qnw=";
+        };
+        patches = [ ];
+        doCheck = false;
+      });
+
     };
   };
 in
