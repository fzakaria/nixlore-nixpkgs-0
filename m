From: "cremarch" <info@cremarch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli: pin invoke to 2.2.1
Date: Wed, 21 Oct 2026 08:57:42 +0000
Message-ID: <576742.patch.2415b61e7d6c@nixpkgs.nixlore.dev>
In-Reply-To: <576742@nixpkgs.nixlore.dev>
References: <576742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576742/commits/2415b61e7d6cf34170f3e75c2a68928434817f11
X-GitHub-Login: cremarch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

azure-cli requires invoke==2.2.0 and fabric==3.2.2. Since invoke was bumped
to 3.0.3 in nixpkgs, python3Packages.fabric is marked broken
(fabric/fabric#2376), so azure-cli no longer evaluates.

Pin invoke back to 2.2.1 inside azure-cli's python package set, which also
clears fabric's broken flag there.

Closes #575989

Assisted-by: Claude Code (Claude Fable 5.1, claude-fable-5-1)
---
 pkgs/by-name/az/azure-cli/python-packages.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/python-packages.nix b/pkgs/by-name/az/azure-cli/python-packages.nix
index 5b13d293a9fa..53a5fbba500f 100644
--- a/pkgs/by-name/az/azure-cli/python-packages.nix
+++ b/pkgs/by-name/az/azure-cli/python-packages.nix
@@ -125,6 +125,15 @@ let
         meta.downloadPage = "https://github.com/Azure/azure-cli/blob/azure-cli-${version}/src/azure-cli-telemetry/";
       };
 
+      invoke = super.invoke.overridePythonAttrs (attrs: rec {
+        version = "2.2.1";
+        src = fetchPypi {
+          inherit (attrs) pname;
+          inherit version;
+          hash = "sha256-UVv0m0pIkyt5sCRZA0jaIvOcSULf+ZGtH7i4uuob5wc=";
+        };
+      });
+
       # Error loading command module 'batch': No module named 'azure.batch._model_base'
       azure-batch = super.azure-batch.overridePythonAttrs (attrs: rec {
         version = "15.0.0b1";
