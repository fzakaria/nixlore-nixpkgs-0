From: "Emi Katagiri-Simpson" <emi@alchemi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pykeepass-cache: init at 2.0.3
Date: Mon, 10 Nov 2025 01:19:56 +0000
Message-ID: <460216.patch.ad34c1e09258@nixpkgs.nixlore.dev>
In-Reply-To: <460216@nixpkgs.nixlore.dev>
References: <460216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460216/commits/ad34c1e092582c966ef0d6176599940d14aa5801
X-GitHub-Login: alch-emi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pykeepass-cache/default.nix               | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pykeepass-cache/default.nix

diff --git a/pkgs/development/python-modules/pykeepass-cache/default.nix b/pkgs/development/python-modules/pykeepass-cache/default.nix
new file mode 100644
index 000000000000..4d0788715b82
--- /dev/null
+++ b/pkgs/development/python-modules/pykeepass-cache/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  pykeepass,
+  rpyc,
+  python-daemon,
+  setuptools,
+  fetchPypi,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "pykeepass-cache";
+  version = "2.0.3";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-fzb+qC8dACPr+V31DV50ElHzIePdXMX6TtepTY6fYeg=";
+  };
+
+  propagatedBuildInputs = [
+    pykeepass
+    rpyc
+    python-daemon
+  ];
+  pythonImportsCheck = [ "pykeepass_cache" ];
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    homepage = "https://github.com/libkeepass/pykeepass_cache";
+    description = "Drop-in replacement for PyKeePass, providing access to KeePass databases with daemonized caching";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.alch-emi ];
+    platforms = lib.platforms.linux;
+    # Note: An official changelog is not published by the package authors
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3eef16dbee78..ba37b579dc9e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13411,6 +13411,8 @@ self: super: with self; {
 
   pykeepass = callPackage ../development/python-modules/pykeepass { };
 
+  pykeepass-cache = callPackage ../development/python-modules/pykeepass-cache { };
+
   pykerberos = callPackage ../development/python-modules/pykerberos { krb5-c = pkgs.krb5; };
 
   pykeyatome = callPackage ../development/python-modules/pykeyatome { };
