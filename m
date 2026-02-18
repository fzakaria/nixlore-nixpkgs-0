From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/44] i3wsr: migrate to by-name
Date: Wed, 18 Feb 2026 16:33:24 +0000
Message-ID: <491803.patch.ff6ccf3c08e2@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/ff6ccf3c08e28ec1cbbc848b67c27c15582616b9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/wsr.nix | 40 --------------------
 pkgs/by-name/i3/i3wsr/package.nix            | 40 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 40 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/wsr.nix
 create mode 100644 pkgs/by-name/i3/i3wsr/package.nix

diff --git a/pkgs/applications/window-managers/i3/wsr.nix b/pkgs/applications/window-managers/i3/wsr.nix
deleted file mode 100644
index 0a8dfd4949ce..000000000000
--- a/pkgs/applications/window-managers/i3/wsr.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  libxcb,
-  python3,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "i3wsr";
-  version = "3.1.2";
-
-  src = fetchFromGitHub {
-    owner = "roosta";
-    repo = "i3wsr";
-    rev = "v${version}";
-    hash = "sha256-8cQM2M9XjS4FSSX1/WHqmTP842Ahd1XoaqOWSGSEE0s=";
-  };
-
-  cargoHash = "sha256-d+pFDvmfsuJbanUlheHxln9BY1HxU3UQE+pWRthGcc4=";
-
-  nativeBuildInputs = [ python3 ];
-  buildInputs = [ libxcb ];
-
-  # has not tests
-  doCheck = false;
-
-  meta = {
-    mainProgram = "i3wsr";
-    description = "Automatically change i3 workspace names based on their contents";
-    longDescription = ''
-      Automatically sets the workspace names to match the windows on the workspace.
-      The chosen name for a workspace is a user-defined composite of the WM_CLASS X11
-      window property for each window in a workspace.
-    '';
-    homepage = "https://github.com/roosta/i3wsr";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.sebbadk ];
-  };
-}
diff --git a/pkgs/by-name/i3/i3wsr/package.nix b/pkgs/by-name/i3/i3wsr/package.nix
new file mode 100644
index 000000000000..0a8dfd4949ce
--- /dev/null
+++ b/pkgs/by-name/i3/i3wsr/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  libxcb,
+  python3,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "i3wsr";
+  version = "3.1.2";
+
+  src = fetchFromGitHub {
+    owner = "roosta";
+    repo = "i3wsr";
+    rev = "v${version}";
+    hash = "sha256-8cQM2M9XjS4FSSX1/WHqmTP842Ahd1XoaqOWSGSEE0s=";
+  };
+
+  cargoHash = "sha256-d+pFDvmfsuJbanUlheHxln9BY1HxU3UQE+pWRthGcc4=";
+
+  nativeBuildInputs = [ python3 ];
+  buildInputs = [ libxcb ];
+
+  # has not tests
+  doCheck = false;
+
+  meta = {
+    mainProgram = "i3wsr";
+    description = "Automatically change i3 workspace names based on their contents";
+    longDescription = ''
+      Automatically sets the workspace names to match the windows on the workspace.
+      The chosen name for a workspace is a user-defined composite of the WM_CLASS X11
+      window property for each window in a workspace.
+    '';
+    homepage = "https://github.com/roosta/i3wsr";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.sebbadk ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 29161c368e8f..1ae73fd0c291 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9505,8 +9505,6 @@ with pkgs;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
-  i3wsr = callPackage ../applications/window-managers/i3/wsr.nix { };
-
   i3-wk-switch = callPackage ../applications/window-managers/i3/wk-switch.nix { };
 
   workstyle = callPackage ../applications/window-managers/i3/workstyle.nix { };
