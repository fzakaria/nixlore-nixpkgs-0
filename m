From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] knock: init at 0.0.2 by migrating to by-name
Date: Tue, 09 Jun 2026 01:25:06 +0000
Message-ID: <529731.patch.a591bc846de9@nixpkgs.nixlore.dev>
In-Reply-To: <529731@nixpkgs.nixlore.dev>
References: <529731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529731/commits/a591bc846de9c37d2a9dec896325d48d81b5d4c0
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation was never actually referenced from all-packages.nix, so
this commit causes it to appear as a new package.
---
 pkgs/by-name/kn/knock/package.nix       | 41 +++++++++++++++++++++++++
 pkgs/tools/networking/knock/package.nix | 39 -----------------------
 2 files changed, 41 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/kn/knock/package.nix
 delete mode 100644 pkgs/tools/networking/knock/package.nix

diff --git a/pkgs/by-name/kn/knock/package.nix b/pkgs/by-name/kn/knock/package.nix
new file mode 100644
index 000000000000..84badec6cbcf
--- /dev/null
+++ b/pkgs/by-name/kn/knock/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromCodeberg,
+  installShellFiles,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "knock";
+  version = "0.0.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "nat-418";
+    repo = "knock";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-K+L4F4bTERQSqISAmfyps/U5GJ2N0FdJ3RmpiUmt4uA=";
+  };
+
+  vendorHash = "sha256-wkSXdIgfkHbVJYsgm/hLAeKA9geof92U3mzSzt7eJE8=";
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installManPage man/man1/knock.1
+  '';
+
+  meta = {
+    description = "Simple CLI network reachability tester";
+    homepage = "https://codeberg.org/nat-418/knock";
+    license = lib.licenses.bsd0;
+    changelog = "https://codeberg.org/nat-418/knock/raw/branch/trunk/CHANGELOG.md";
+    maintainers = with lib.maintainers; [ nat-418 ];
+  };
+})
diff --git a/pkgs/tools/networking/knock/package.nix b/pkgs/tools/networking/knock/package.nix
deleted file mode 100644
index 2ac33f93294f..000000000000
--- a/pkgs/tools/networking/knock/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromCodeberg,
-  installShellFiles,
-}:
-
-buildGoModule rec {
-  pname = "knock";
-  version = "0.0.2";
-
-  src = fetchFromCodeberg {
-    owner = "nat-418";
-    repo = "knock";
-    rev = "v${version}";
-    hash = "sha256-K+L4F4bTERQSqISAmfyps/U5GJ2N0FdJ3RmpiUmt4uA=";
-  };
-
-  vendorHash = "sha256-wkSXdIgfkHbVJYsgm/hLAeKA9geof92U3mzSzt7eJE8=";
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = ''
-    installManPage man/man1/knock.1
-  '';
-
-  meta = {
-    description = "Simple CLI network reachability tester";
-    homepage = "https://codeberg.org/nat-418/knock";
-    license = lib.licenses.bsd0;
-    changelog = "https://codeberg.org/nat-418/knock/raw/branch/trunk/CHANGELOG.md";
-    maintainers = with lib.maintainers; [ nat-418 ];
-  };
-}
