From: "Jonas Eana" <jonas@eana.ro>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.upnpclient: init at 2.0.3
Date: Tue, 19 May 2026 07:19:01 +0000
Message-ID: <521843.patch.1ae63d4ca588@nixpkgs.nixlore.dev>
In-Reply-To: <521843@nixpkgs.nixlore.dev>
References: <521843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521843/commits/1ae63d4ca58881331b729fcf788067c54e1df29a
X-GitHub-Login: eana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/upnpclient/default.nix     | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/upnpclient/default.nix

diff --git a/pkgs/development/python-modules/upnpclient/default.nix b/pkgs/development/python-modules/upnpclient/default.nix
new file mode 100644
index 000000000000..abfc739ee2b8
--- /dev/null
+++ b/pkgs/development/python-modules/upnpclient/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  requests,
+  python-dateutil,
+  lxml,
+  ifaddr,
+  pytestCheckHook,
+  pytest-cov-stub,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "upnpclient";
+  version = "2.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "flyte";
+    repo = "upnpclient";
+    tag = finalAttrs.version;
+    hash = "sha256-bT7oNCYAKJvhCaSczLWnDAy+ULqhjP+3ZvFnIGAb+Ww=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    requests
+    python-dateutil
+    lxml
+    ifaddr
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  pythonImportsCheck = [ "upnpclient" ];
+
+  meta = {
+    description = "Python 3 library for accessing UPnP devices";
+    homepage = "https://github.com/flyte/upnpclient";
+    changelog = "https://github.com/flyte/upnpclient/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eana ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 75a1ff10b2df..d518eed1c3e6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20827,6 +20827,8 @@ self: super: with self; {
 
   uploadserver = callPackage ../development/python-modules/uploadserver { };
 
+  upnpclient = callPackage ../development/python-modules/upnpclient { };
+
   upnpy = callPackage ../development/python-modules/upnpy { };
 
   uproot = callPackage ../development/python-modules/uproot { };
