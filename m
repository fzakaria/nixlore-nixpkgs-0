From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] azure-cli-extensions.arcdata: init at 1.5.25
Date: Wed, 17 Sep 2025 16:20:52 +0000
Message-ID: <443796.patch.6da4dcaaa52d@nixpkgs.nixlore.dev>
In-Reply-To: <443796@nixpkgs.nixlore.dev>
References: <443796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443796/commits/6da4dcaaa52dd0fa1c2e3e8e38c3b29bd2d312f4
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../az/azure-cli/extensions-manual.nix        | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index b6a875856537..c4ad59622780 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -90,6 +90,26 @@
     meta.maintainers = with lib.maintainers; [ techknowlogick ];
   };
 
+  arcdata = mkAzExtension {
+    pname = "arcdata";
+    version = "1.5.25";
+    url = "https://azurearcdatacli.z13.web.core.windows.net/arcdata-1.5.25-py2.py3-none-any.whl";
+    hash = "sha256-/ejgjd/O37GtS6/+gzsscImoLllaDYCl2LS8m+pulTw=";
+    description = "Tools for managing ArcData";
+    propagatedBuildInputs = with python3Packages; [
+      jinja2
+      jsonpatch
+      jsonpath-ng
+      jsonschema
+      kubernetes
+      ndjson
+      pem
+      pydash
+      regex
+    ];
+    meta.maintainers = with lib.maintainers; [ techknowlogick ];
+  };
+
   azure-devops = mkAzExtension rec {
     pname = "azure-devops";
     version = "1.0.2";
