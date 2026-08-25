From: "Priyanshu Tripathi" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.ciscoisesdk: init at 2.4.5
Date: Tue, 25 Aug 2026 12:54:42 +0000
Message-ID: <556393.patch.4fa79a12707f@nixpkgs.nixlore.dev>
In-Reply-To: <556393@nixpkgs.nixlore.dev>
References: <556393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556393/commits/4fa79a12707fcb8d35a5f62960713a5b57221815
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ciscoisesdk/default.nix    | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/ciscoisesdk/default.nix

diff --git a/pkgs/development/python-modules/ciscoisesdk/default.nix b/pkgs/development/python-modules/ciscoisesdk/default.nix
new file mode 100644
index 000000000000..13c990308b8a
--- /dev/null
+++ b/pkgs/development/python-modules/ciscoisesdk/default.nix
@@ -0,0 +1,57 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pythonOlder,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  fastjsonschema,
+  requests,
+  requests-toolbelt,
+  xmltodict,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ciscoisesdk";
+  version = "2.4.5";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "CiscoISE";
+    repo = "ciscoisesdk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DidTHJnrG4ptVeURz+M9s68oEqNI8CNghsF+ReUk3so=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    fastjsonschema
+    requests
+    requests-toolbelt
+    xmltodict
+  ];
+
+  pythonImportsCheck = [ "ciscoisesdk" ];
+
+  # The test suite talks to a live Cisco ISE deployment.
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/CiscoISE/ciscoisesdk/releases/tag/${finalAttrs.src.tag}";
+    description = "Cisco Identity Services Engine (ISE) Platform SDK";
+    homepage = "https://github.com/CiscoISE/ciscoisesdk";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      de11n
+      despsyched
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6428544c7d4f..c5b40fe324d1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3126,6 +3126,8 @@ self: super: with self; {
 
   ciscoconfparse2 = callPackage ../development/python-modules/ciscoconfparse2 { };
 
+  ciscoisesdk = callPackage ../development/python-modules/ciscoisesdk { };
+
   ciscomobilityexpress = callPackage ../development/python-modules/ciscomobilityexpress { };
 
   ciso8601 = callPackage ../development/python-modules/ciso8601 { };
