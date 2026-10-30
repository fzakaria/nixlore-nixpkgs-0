From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] python3Packages.python-heatclient: 5.1.0 -> 5.3.0
Date: Fri, 30 Oct 2026 11:21:40 +0000
Message-ID: <580938.patch.6da180a45a01@nixpkgs.nixlore.dev>
In-Reply-To: <580938@nixpkgs.nixlore.dev>
References: <580938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580938/commits/6da180a45a0162a2d979ada73384c9e357effe49
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/python-heatclient/compare/5.1.0...5.3.0
---
 .../python-modules/python-heatclient/default.nix         | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-heatclient/default.nix b/pkgs/development/python-modules/python-heatclient/default.nix
index 4a57db373570..2ee9abfc2dd9 100644
--- a/pkgs/development/python-modules/python-heatclient/default.nix
+++ b/pkgs/development/python-modules/python-heatclient/default.nix
@@ -26,18 +26,23 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-heatclient";
-  version = "5.1.0";
+  version = "5.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "python-heatclient";
     tag = finalAttrs.version;
-    hash = "sha256-KUFpFqjFtuF9VFQ0Fn9oVQSpwsocZhKY6vWtqpefUJs=";
+    hash = "sha256-fqXauJ6sY6gsHa6zv0ukN5C70wo8OQCFI1SrbAQbcXQ=";
   };
 
   env.PBR_VERSION = finalAttrs.version;
 
+  postPatch = ''
+    # pbr needs git to ship subpackages and package data
+    echo "recursive-include heatclient *" > MANIFEST.in
+  '';
+
   build-system = [
     openstackdocstheme
     python-openstackclient
