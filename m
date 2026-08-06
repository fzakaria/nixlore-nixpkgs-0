From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] home-assistant.python3Packages.pytest-homeassistant-custom-component: fix e2e tests
Date: Thu, 06 Aug 2026 14:53:57 +0000
Message-ID: <549900.patch.cbe0baa90db1@nixpkgs.nixlore.dev>
In-Reply-To: <549900@nixpkgs.nixlore.dev>
References: <549900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549900/commits/cbe0baa90db190428a6b14568acf7715b1deef06
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...t-homeassistant-custom-component-tmpdir.patch | 16 ++++++++++++++++
 .../pytest-homeassistant-custom-component.nix    |  5 +++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/pytest-homeassistant-custom-component-tmpdir.patch

diff --git a/pkgs/servers/home-assistant/pytest-homeassistant-custom-component-tmpdir.patch b/pkgs/servers/home-assistant/pytest-homeassistant-custom-component-tmpdir.patch
new file mode 100644
index 000000000000..906742eeac53
--- /dev/null
+++ b/pkgs/servers/home-assistant/pytest-homeassistant-custom-component-tmpdir.patch
@@ -0,0 +1,16 @@
+diff --git a/src/pytest_homeassistant_custom_component/common.py b/src/pytest_homeassistant_custom_component/common.py
+--- a/src/pytest_homeassistant_custom_component/common.py
++++ b/src/pytest_homeassistant_custom_component/common.py
+@@ -167,7 +167,11 @@
+ 
+ def get_test_config_dir(*add_path):
+     """Return a path to a test config dir."""
+-    return os.path.join(os.path.dirname(__file__), "testing_config", *add_path)
++    if not hasattr(get_test_config_dir, "_tmpdir"):
++        import tempfile
++        get_test_config_dir._tmpdir = tempfile.mkdtemp(prefix="pytest-hass-")
++        os.makedirs(os.path.join(get_test_config_dir._tmpdir, "testing_config"), exist_ok=True)
++    return os.path.join(get_test_config_dir._tmpdir, "testing_config", *add_path)
+ 
+ 
+ class StoreWithoutWriteLoad[_T: (Mapping[str, Any] | Sequence[Any])](storage.Store[_T]):
diff --git a/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix b/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
index 4973219c462f..529c7e9e3a92 100644
--- a/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
+++ b/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
@@ -31,6 +31,11 @@ buildPythonPackage rec {
     hash = "sha256-odLMKgdhaG0Wd6Pi4pX4WtCosKxSDRIALhiVjah16no=";
   };
 
+  patches = [
+    # e2e tests should write temporary files into a temporary directory instead of into the installation directory aka the nix store
+    ./pytest-homeassistant-custom-component-tmpdir.patch
+  ];
+
   build-system = [ setuptools ];
 
   pythonRemoveDeps = true;
