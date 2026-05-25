From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netboxPlugins.netbox-custom-objects: init at 0.5.1
Date: Mon, 25 May 2026 09:49:16 +0000
Message-ID: <523936.patch.a8ef5e226b8e@nixpkgs.nixlore.dev>
In-Reply-To: <523936@nixpkgs.nixlore.dev>
References: <523936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523936/commits/a8ef5e226b8efb11bc385c6e7360821961163e5d
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-custom-objects/package.nix | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-custom-objects/package.nix

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-custom-objects/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-custom-objects/package.nix
new file mode 100644
index 000000000000..2cc4444bc49f
--- /dev/null
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-custom-objects/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  python,
+}:
+
+buildPythonPackage rec {
+  pname = "netbox-custom-objects";
+  version = "0.5.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "netboxlabs";
+    repo = "netbox-custom-objects";
+    tag = "v${version}";
+    hash = "sha256-8PEqt6TpoQ8ncyZPesRos0BQHF3cKIzgoFr56v8UTTY=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+
+  pythonImportsCheck = [ "netbox_custom_objects" ];
+
+  meta = {
+    description = "NetBox plugin to create new object types";
+    homepage = "https://github.com/netboxlabs/netbox-custom-objects";
+    changelog = "https://github.com/netboxlabs/netbox-custom-objects/releases/tag/${src.tag}";
+    license = lib.licenses.netboxLimitedUse;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+}
