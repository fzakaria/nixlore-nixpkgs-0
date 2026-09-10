From: "stamnostomp" <stamno@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] proton-vpn-api-core: 5.2.5 -> 5.5.11
Date: Thu, 10 Sep 2026 19:41:50 +0000
Message-ID: <561983.patch.ed484ebf71e5@nixpkgs.nixlore.dev>
In-Reply-To: <561983@nixpkgs.nixlore.dev>
References: <561983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561983/commits/ed484ebf71e5f655557e647cba0cec4ff12e0857
X-GitHub-Login: stamnostomp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ProtonVPN/python-proton-vpn-api-core/blob/stable/versions.yml

Build fixes:
- disable tests requiring the Rust extension proton.vpn.platform, which upstream's Python build does not produce

Assisted-by: opencode big-pickle
---
 .../python-modules/proton-vpn-api-core/default.nix  | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/proton-vpn-api-core/default.nix b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
index bc286d401c03..4d7564a84a67 100644
--- a/pkgs/development/python-modules/proton-vpn-api-core/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "proton-vpn-api-core";
-  version = "5.2.5";
+  version = "5.5.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "python-proton-vpn-api-core";
     rev = "v${version}";
-    hash = "sha256-OGbms0FP0UjHjqvzlFpJIZo3bPFirVcwtVgvAvA9QZA=";
+    hash = "sha256-X2oUeeFSyKw0R2pJTthESofTW4voZ8V669mliYZMsl4=";
   };
 
   postPatch = ''
@@ -114,6 +114,15 @@ buildPythonPackage rec {
     "test_ensure_configuration_file_is_deleted"
   ];
 
+  disabledTestPaths = [
+    # Require the Rust extension `proton.vpn.platform`, which upstream's
+    # Python build does not produce.
+    "tests/python/binary_status"
+    "tests/python/local_agent"
+    "tests/python/test_logging.py"
+    "tests/python/test_modules_exist.py"
+  ];
+
   meta = {
     description = "Acts as a facade to the other Proton VPN components, exposing a uniform API to the available Proton VPN services";
     homepage = "https://github.com/ProtonVPN/python-proton-vpn-api-core";
