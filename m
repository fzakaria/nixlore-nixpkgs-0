From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] netboxPlugins.netbox-validity: init at 3.5.0
Date: Sun, 24 May 2026 23:18:10 +0000
Message-ID: <523812.patch.785bece302c1@nixpkgs.nixlore.dev>
In-Reply-To: <523812@nixpkgs.nixlore.dev>
References: <523812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523812/commits/785bece302c1e3442b9ea0fffa26d5b3fe6628b5
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-validity/package.nix       | 81 +++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-validity/package.nix

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-validity/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-validity/package.nix
new file mode 100644
index 000000000000..c81b8a320953
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-validity/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  python,
+
+  boto3,
+  deepdiff,
+  dimi,
+  django-bootstrap5,
+  dulwich,
+  jq,
+  netmiko,
+  pydantic,
+  scrapli-netconf,
+  simpleeval,
+  textfsm,
+  ttp,
+  xmltodict,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-validity";
+  version = "3.5.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "amyasnikov";
+    repo = "validity";
+    tag = finalAttrs.version;
+    hash = "sha256-LKuyzO1CXAHCspT4AhHkK0NH3RelL/kGBXFOdaKHlOU=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonRelaxDeps = [
+    "django-bootstrap5"
+    "simpleeval"
+    "textfsm"
+    "xmltodict"
+  ];
+
+  dependencies = [
+    boto3
+    deepdiff
+    dimi
+    django-bootstrap5
+    dulwich
+    jq
+    netmiko
+    pydantic
+    simpleeval
+    scrapli-netconf
+    textfsm
+    ttp
+    xmltodict
+  ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+
+  pythonImportsCheck = [ "validity" ];
+
+  passthru.pluginName = "validity";
+
+  meta = {
+    description = "NetBox plugin to validate network devices";
+    homepage = "https://github.com/amyasnikov/validity";
+    changelog = "https://github.com/amyasnikov/validity/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
