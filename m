From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gradio: add CPE information
Date: Fri, 20 Nov 2026 17:05:19 +0000
Message-ID: <590922.patch.21876fbd3174@nixpkgs.nixlore.dev>
In-Reply-To: <590922@nixpkgs.nixlore.dev>
References: <590922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590922/commits/21876fbd31748b5e3d3a2bfe9143cbf6474894c2
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gradio is broken atm, but that is due to mcp
---
 pkgs/development/python-modules/gradio/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index 710928ee543c..fddedb289a05 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -492,6 +492,9 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/gradio-app/gradio/releases/tag/${finalAttrs.src.tag}";
     description = "Python library for easily interacting with trained machine learning models";
     license = lib.licenses.asl20;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gradio_project" finalAttrs.version // {
+      target_sw = "python";
+    };
     maintainers = with lib.maintainers; [ pbsds ];
   };
 })
