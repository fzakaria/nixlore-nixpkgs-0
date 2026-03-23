From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.qtile: enable tests
Date: Mon, 23 Mar 2026 00:14:08 +0000
Message-ID: <502350.patch.87709b57a93d@nixpkgs.nixlore.dev>
In-Reply-To: <502350@nixpkgs.nixlore.dev>
References: <502350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502350/commits/87709b57a93d44679637e3f9845380a536b73a13
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qtile/default.nix          | 78 ++++++++++++++++++-
 .../python-modules/qtile/fix-test-net.patch   | 63 +++++++++++++++
 2 files changed, 140 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/qtile/fix-test-net.patch

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index 7c5454fea78d..74c7bf7752dd 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -32,6 +32,22 @@
   libxcb-wm,
   xcffib,
   nixosTests,
+  anyio,
+  fontconfig,
+  gdk-pixbuf,
+  gobject-introspection,
+  gtk3,
+  isort,
+  librsvg,
+  pytest-asyncio,
+  pytest-httpbin,
+  pytest-xdist,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+  wxsvg,
+  xorg-server,
+  xterm,
+  xvfb,
   extraPackages ? [ ],
 }:
 
@@ -50,10 +66,16 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-5XHzlS/Knw/VmVtnM7wToJ/F12GAa2lwdWuXBJHXnZM=";
   };
 
+  patches = [
+    # https://github.com/qtile/qtile/pull/5889
+    ./fix-test-net.patch
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
   ];
+
   nativeBuildInputs = [
     pkg-config
     wayland-scanner
@@ -105,7 +127,61 @@ buildPythonPackage (finalAttrs: {
     aiohttp
   ];
 
-  doCheck = false;
+  pythonImportsCheck = [ "libqtile" ];
+
+  checkInputs = [
+    gtk3
+    librsvg
+  ];
+
+  nativeCheckInputs = [
+    anyio
+    fontconfig
+    gdk-pixbuf
+    gobject-introspection
+    isort
+    pytest-asyncio
+    pytest-httpbin
+    pytest-xdist
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+    wxsvg
+    xorg-server
+    xterm
+    xvfb
+  ];
+
+  preCheck = ''
+    export PATH=$PATH:$out/bin
+  '';
+
+  disabledTests = [
+    # ModuleNotFoundError: No module named 'libqtile'
+    # known issue upstream: https://github.com/qtile/qtile/issues/5883
+    "test_identify_output"
+
+    # caused by dbus-fast trying to read '/var/lib/dbus/machine-id'
+    "test_defaults"
+    "test_device_actions"
+    "test_adapter_actions"
+    "test_statusnotifier_defaults"
+    "test_custom_symbols"
+    "test_statusnotifier_defaults_vertical_bar"
+    "test_default_show_battery"
+    "test_statusnotifier_icon_size"
+    "test_missing_adapter"
+    "test_statusnotifier_left_click"
+    "test_default_text"
+    "test_statusnotifier_left_click_vertical_bar"
+    "test_default_device"
+
+    # PermissionError: [Errno 13] Permission denied: '/var'
+    "test_thermal_zone_getting_value"
+
+    # Probably won't work in the Nix sandbox due to `xcffib.ConnectionException`
+    "test_urgent_hook_fire"
+  ];
+
   passthru = {
     tests.qtile = nixosTests.qtile;
     providedSessions = [ "qtile" ];
diff --git a/pkgs/development/python-modules/qtile/fix-test-net.patch b/pkgs/development/python-modules/qtile/fix-test-net.patch
new file mode 100644
index 000000000000..6230f22c665d
--- /dev/null
+++ b/pkgs/development/python-modules/qtile/fix-test-net.patch
@@ -0,0 +1,63 @@
+From 71c70072524ee2fb2f4683861236894e51c50d6e Mon Sep 17 00:00:00 2001
+From: elParaguayo <elparaguayocode@gmail.com>
+Date: Tue, 24 Mar 2026 20:38:18 +0000
+Subject: [PATCH] Fix test_net.py
+
+The test uses a fake psutil module to get net statistics. However,
+values are increased between tests and so will fail if tests are run in
+a different order. We fix this by resetting stats between tests.
+---
+ test/widgets/test_net.py | 12 +++++++-----
+ 1 file changed, 7 insertions(+), 5 deletions(-)
+
+diff --git a/test/widgets/test_net.py b/test/widgets/test_net.py
+index dcb0966c50..ea6a849a3a 100644
+--- a/test/widgets/test_net.py
++++ b/test/widgets/test_net.py
+@@ -34,6 +34,8 @@ def __init__(self, up, down):
+ @pytest.fixture
+ def patch_net(fake_qtile, monkeypatch, fake_window):
+     def build_widget(**kwargs):
++        MockPsutil.up = 0
++        MockPsutil.down = 0
+         monkeypatch.setitem(sys.modules, "psutil", MockPsutil("psutil"))
+         from libqtile.widget import net
+
+@@ -62,15 +64,15 @@ def test_net_defaults(patch_net):
+ def test_net_single_interface(patch_net):
+     """Display single named interface"""
+     net2 = patch_net(interface="wlp58s0")
+-    assert net2.poll() == "wlp58s0: U 40.0kB 160.0kB D 1.2MB 4.8MB T 1.24MB 4.96MB"
++    assert net2.poll() == "wlp58s0: U 40.0kB 80.0kB D 1.2MB 2.4MB T 1.24MB 2.48MB"
+
+
+ def test_net_list_interface(patch_net):
+     """Display multiple named interfaces"""
+     net2 = patch_net(interface=["wlp58s0", "lo"])
+     assert net2.poll() == (
+-        "wlp58s0: U 40.0kB 240.0kB D 1.2MB 7.2MB T 1.24MB 7.44MB lo: U 40.0kB "
+-        "240.0kB D 1.2MB 7.2MB T 1.24MB 7.44MB"
++        "wlp58s0: U 40.0kB 80.0kB D 1.2MB 2.4MB T 1.24MB 2.48MB "
++        "lo: U 40.0kB 80.0kB D 1.2MB 2.4MB T 1.24MB 2.48MB"
+     )
+
+
+@@ -83,7 +85,7 @@ def test_net_invalid_interface(patch_net):
+ def test_net_use_bits(patch_net):
+     """Display all interfaces in bits rather than bytes"""
+     net4 = patch_net(use_bits=True)
+-    assert net4.poll() == "all: U 320.0kb 2.56Mb D 9.6Mb 76.8Mb T 9.92Mb 79.36Mb"
++    assert net4.poll() == "all: U 320.0kb 640.0kb D 9.6Mb 19.2Mb T 9.92Mb 19.84Mb"
+
+
+ def test_net_convert_zero_b(patch_net):
+@@ -95,7 +97,7 @@ def test_net_convert_zero_b(patch_net):
+ def test_net_use_prefix(patch_net):
+     """Tests `prefix` configurable option"""
+     net6 = patch_net(prefix="M")
+-    assert net6.poll() == "all: U 0.04MB 440.0kB D 1.2MB 13.2MB T 1.24MB 13.64MB"
++    assert net6.poll() == "all: U 0.04MB 80.0kB D 1.2MB 2.4MB T 1.24MB 2.48MB"
+
+
+ def test_net_missing_interface(patch_net):
+
