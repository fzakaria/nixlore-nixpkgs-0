From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.async-upnp-client: 0.45.0 -> 0.46.0
Date: Sun, 16 Nov 2025 17:16:49 +0000
Message-ID: <462302.patch.06f9e9f91b3f@nixpkgs.nixlore.dev>
In-Reply-To: <462302@nixpkgs.nixlore.dev>
References: <462302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462302/commits/06f9e9f91b3fd26939c59a8e5643a8b0a8592ade
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/StevenLooman/async_upnp_client/compare/0.45.0...0.46.0

Changelog: https://github.com/StevenLooman/async_upnp_client/blob/0.46.0/CHANGES.rst
---
 .../python-modules/async-upnp-client/default.nix  | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/async-upnp-client/default.nix b/pkgs/development/python-modules/async-upnp-client/default.nix
index b88e8b942788..77f6c6d32695 100644
--- a/pkgs/development/python-modules/async-upnp-client/default.nix
+++ b/pkgs/development/python-modules/async-upnp-client/default.nix
@@ -21,25 +21,16 @@
 
 buildPythonPackage rec {
   pname = "async-upnp-client";
-  version = "0.45.0";
+  version = "0.46.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "StevenLooman";
     repo = "async_upnp_client";
     tag = version;
-    hash = "sha256-bRUEnedPDFBgpJeDPRG6e6fQUJ/R2RaasVKHZX7COp8=";
+    hash = "sha256-M8ctS8TvYS01fWfAIKkOMMmp3+FzJLB7Eq+weS2EqI4=";
   };
 
-  pythonRelaxDeps = [
-    "defusedxml"
-  ];
-
-  pythonRemoveDeps = [
-    # https://github.com/StevenLooman/async_upnp_client/pull/278
-    "async-timeout"
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -56,8 +47,6 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    "test_decode_ssdp_packet"
-    "test_microsoft_butchers_ssdp"
     # socket.gaierror: [Errno -2] Name or service not known
     "test_async_get_local_ip"
     "test_get_local_ip"
