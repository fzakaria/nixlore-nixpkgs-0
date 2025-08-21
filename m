From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/40] avell-unofficial-control-center: move to by-name
Date: Thu, 21 Aug 2025 16:51:24 +0000
Message-ID: <435614.patch.5f7d2e6cc7bf@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/5f7d2e6cc7bff2bb160183d084243bc8891e00d2
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 35 -------------------
 .../package.nix                               | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ---
 3 files changed, 35 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/applications/misc/avell-unofficial-control-center/default.nix
 create mode 100644 pkgs/by-name/av/avell-unofficial-control-center/package.nix

diff --git a/pkgs/applications/misc/avell-unofficial-control-center/default.nix b/pkgs/applications/misc/avell-unofficial-control-center/default.nix
deleted file mode 100644
index 8001a3d168cf..000000000000
--- a/pkgs/applications/misc/avell-unofficial-control-center/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3Packages,
-}:
-
-python3Packages.buildPythonApplication {
-  pname = "avell-unofficial-control-center";
-  version = "1.0.4";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "rodgomesc";
-    repo = "avell-unofficial-control-center";
-    # https://github.com/rodgomesc/avell-unofficial-control-center/issues/58
-    rev = "e32e243e31223682a95a719bc58141990eef35e6";
-    sha256 = "1qz1kv7p09nxffndzz9jlkzpfx26ppz66f8603zyamjq9dqdmdin";
-  };
-
-  # No tests included
-  doCheck = false;
-
-  propagatedBuildInputs = with python3Packages; [
-    pyusb
-    elevate
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/rodgomesc/avell-unofficial-control-center";
-    description = "Software for controlling RGB keyboard lights on some gaming laptops that use ITE Device(8291) Rev 0.03";
-    mainProgram = "aucc";
-    license = licenses.mit;
-    maintainers = with maintainers; [ rkitover ];
-  };
-}
diff --git a/pkgs/by-name/av/avell-unofficial-control-center/package.nix b/pkgs/by-name/av/avell-unofficial-control-center/package.nix
new file mode 100644
index 000000000000..8001a3d168cf
--- /dev/null
+++ b/pkgs/by-name/av/avell-unofficial-control-center/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "avell-unofficial-control-center";
+  version = "1.0.4";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "rodgomesc";
+    repo = "avell-unofficial-control-center";
+    # https://github.com/rodgomesc/avell-unofficial-control-center/issues/58
+    rev = "e32e243e31223682a95a719bc58141990eef35e6";
+    sha256 = "1qz1kv7p09nxffndzz9jlkzpfx26ppz66f8603zyamjq9dqdmdin";
+  };
+
+  # No tests included
+  doCheck = false;
+
+  propagatedBuildInputs = with python3Packages; [
+    pyusb
+    elevate
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/rodgomesc/avell-unofficial-control-center";
+    description = "Software for controlling RGB keyboard lights on some gaming laptops that use ITE Device(8291) Rev 0.03";
+    mainProgram = "aucc";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rkitover ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dfa45aa510e5..843981ca7e6b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15304,10 +15304,6 @@ with pkgs;
 
   autotiling = python3Packages.callPackage ../misc/autotiling { };
 
-  avell-unofficial-control-center =
-    callPackage ../applications/misc/avell-unofficial-control-center
-      { };
-
   brgenml1lpr = pkgsi686Linux.callPackage ../misc/cups/drivers/brgenml1lpr { };
 
   foomatic-db-ppds-withNonfreeDb = callPackage ../by-name/fo/foomatic-db-ppds/package.nix {
