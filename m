From: "Emi Katagiri-Simpson" <emi@alchemi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] passhole: Init at 1.10.1
Date: Mon, 10 Nov 2025 01:19:57 +0000
Message-ID: <460216.patch.26ff07b894a1@nixpkgs.nixlore.dev>
In-Reply-To: <460216@nixpkgs.nixlore.dev>
References: <460216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460216/commits/26ff07b894a1e49d2ffe73e6d5dc4560cc886010
X-GitHub-Login: alch-emi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passhole is a pass-inspired command-line interface for the open-source
password management database format used by KeePassXC.  More information
is available on the project's GitHub: https://github.com/Evidlo/passhole
---
 pkgs/by-name/pa/passhole/package.nix          | 67 +++++++++++++++++++
 .../passhole/remove-future-dependency.patch   | 12 ++++
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/pa/passhole/package.nix
 create mode 100644 pkgs/by-name/pa/passhole/remove-future-dependency.patch

diff --git a/pkgs/by-name/pa/passhole/package.nix b/pkgs/by-name/pa/passhole/package.nix
new file mode 100644
index 000000000000..b891ab00bc0f
--- /dev/null
+++ b/pkgs/by-name/pa/passhole/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  fetchPypi,
+  python3Packages,
+  nix-update-script,
+  fetchpatch2,
+}:
+
+let
+  inherit (python3Packages)
+    pynput
+    pykeepass
+    pykeepass-cache
+    colorama
+    pyotp
+    qrcode
+    buildPythonApplication
+    setuptools
+    ;
+in
+
+buildPythonApplication rec {
+  pname = "passhole";
+  version = "1.10.1";
+
+  patches = [
+    # Until version v1.10.2 or later is released, passhole's dependencies
+    # include "future", an vestigial Python2 compatibility layer.
+    # The inclusion of this dependency breaks the build on newer versions
+    # of Python, so we remove it here.
+    #
+    # Once this patch is included in an upstream release, it can be safely
+    # removed from here.
+    (fetchpatch2 {
+      name = "remove-future-dependency.patch";
+      url = "https://github.com/Evidlo/passhole/commit/a6d688af8cdfec0d33fddf6c18a72aeea154d207.patch?full_index=1";
+      sha256 = "AF2dGFlkaIgvLjtE6Wnp20G7e3EVPouZC9HYQyuZKhE=";
+    })
+  ];
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "5x8RA5H0DxAAI0deLXhUSy+q5vGixCWHU4d9FYXRcdE=";
+  };
+  propagatedBuildInputs = [
+    pynput
+    pykeepass
+    pykeepass-cache
+    colorama
+    pyotp
+    qrcode
+  ];
+
+  pythonImportsCheck = [ "passhole" ];
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  passthru.updateScript = nix-update-script { };
+  meta = with lib; {
+    homepage = "https://github.com/Evidlo/passhole";
+    description = "CLI KeePass client with dmenu support";
+    license = licenses.gpl3Only;
+    maintainers = [ lib.maintainers.alch-emi ];
+    platforms = lib.platforms.linux;
+    mainProgram = "passhole"; # Also available as the "ph" alias
+    changelog = "https://github.com/Evidlo/passhole/blob/master/CHANGELOG.rst";
+  };
+}
diff --git a/pkgs/by-name/pa/passhole/remove-future-dependency.patch b/pkgs/by-name/pa/passhole/remove-future-dependency.patch
new file mode 100644
index 000000000000..fe89e56a6fea
--- /dev/null
+++ b/pkgs/by-name/pa/passhole/remove-future-dependency.patch
@@ -0,0 +1,12 @@
+diff --git a/setup.py b/setup.py
+index 943e319..b90edec 100644
+--- a/setup.py
++++ b/setup.py
+@@ -24,7 +24,6 @@ setup(
+         "pykeepass>=4.0.3",
+         "pykeepass_cache",
+         "colorama",
+-        "future",
+         "pyotp",
+         "qrcode",
+     ],
