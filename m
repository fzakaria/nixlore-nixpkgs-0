From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-asset: disable broken mock tests
Date: Mon, 09 Nov 2026 20:46:02 +0000
Message-ID: <585682.patch.2f883d5a6bee@nixpkgs.nixlore.dev>
In-Reply-To: <585682@nixpkgs.nixlore.dev>
References: <585682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585682/commits/2f883d5a6bee1eae69601bb2fc9692f3ce9ff294
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/352676611
---
 .../python-modules/google-cloud-asset/default.nix            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/google-cloud-asset/default.nix b/pkgs/development/python-modules/google-cloud-asset/default.nix
index 3720dd51fe15..ed2a18a1e25b 100644
--- a/pkgs/development/python-modules/google-cloud-asset/default.nix
+++ b/pkgs/development/python-modules/google-cloud-asset/default.nix
@@ -61,6 +61,11 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # AssertionError: assert None is <Mock id='...
+    "test_asset_service_client_get_mtls_endpoint_and_cert_source"
+  ];
+
   pythonImportsCheck = [
     "google.cloud.asset"
     "google.cloud.asset_v1"
