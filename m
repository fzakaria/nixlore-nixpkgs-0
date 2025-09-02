From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.gotenberg-client: 0.10.0 -> 0.11.0
Date: Tue, 02 Sep 2025 13:50:01 +0000
Message-ID: <439561.patch.d0a3a524d86d@nixpkgs.nixlore.dev>
In-Reply-To: <439561@nixpkgs.nixlore.dev>
References: <439561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439561/commits/d0a3a524d86dda4503b4c913090325dab2f4b03b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/stumpylog/gotenberg-client/releases/tag/0.11.0
---
 .../python-modules/gotenberg-client/default.nix     | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/gotenberg-client/default.nix b/pkgs/development/python-modules/gotenberg-client/default.nix
index 08f6bba80209..3f2cb9c04844 100644
--- a/pkgs/development/python-modules/gotenberg-client/default.nix
+++ b/pkgs/development/python-modules/gotenberg-client/default.nix
@@ -9,26 +9,27 @@
 }:
 buildPythonPackage rec {
   pname = "gotenberg-client";
-  version = "0.10.0";
+  version = "0.11.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "stumpylog";
     repo = "gotenberg-client";
     tag = version;
-    hash = "sha256-eDYgKbNeNCIdENo6DVmcABRwP5JUMCJW7NtbPOA5aqg=";
+    hash = "sha256-a/GXVhZtxGgmx5mb8hozbXAI9ecrl0c6BIz3BNekA8Q=";
   };
 
-  nativeBuildInputs = [ hatchling ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     httpx
   ]
   ++ lib.optionals (pythonOlder "3.11") [ typing-extensions ]
   ++ httpx.optional-dependencies.http2;
 
+  # requires running gotenberg service
+  doCheck = false;
+
   pythonImportsCheck = [ "gotenberg_client" ];
 
   meta = with lib; {
