From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/44] wmfocus: migrate to by-name
Date: Wed, 18 Feb 2026 16:33:30 +0000
Message-ID: <491803.patch.859d686ef778@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/859d686ef778376de9a32b26aa2531ac9366a7c5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/wmfocus.nix            | 50 -------------------
 pkgs/by-name/wm/wmfocus/package.nix           | 50 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 50 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/wmfocus.nix
 create mode 100644 pkgs/by-name/wm/wmfocus/package.nix

diff --git a/pkgs/applications/window-managers/i3/wmfocus.nix b/pkgs/applications/window-managers/i3/wmfocus.nix
deleted file mode 100644
index 3f4740a37df2..000000000000
--- a/pkgs/applications/window-managers/i3/wmfocus.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  libxcb-keysyms,
-  python3,
-  pkg-config,
-  cairo,
-  expat,
-  libxkbcommon,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "wmfocus";
-  version = "1.5.0";
-
-  src = fetchFromGitHub {
-    owner = "svenstaro";
-    repo = "wmfocus";
-    rev = "v${version}";
-    sha256 = "sha256-94MgE2j8HaS8IyzHEDtoqTls2A8xD96v2iAFx9XfMcw=";
-  };
-
-  cargoHash = "sha256-tYzJS/ApjGuvNnGuBEVr54AGcEmDhG9HtirZvtmNslY=";
-
-  nativeBuildInputs = [
-    python3
-    pkg-config
-  ];
-  buildInputs = [
-    cairo
-    expat
-    libxkbcommon
-    libxcb-keysyms
-  ];
-
-  # For now, this is the only available featureset. This is also why the file is
-  # in the i3 folder, even though it might be useful for more than just i3
-  # users.
-  buildFeatures = [ "i3" ];
-
-  meta = {
-    description = "Visually focus windows by label";
-    mainProgram = "wmfocus";
-    homepage = "https://github.com/svenstaro/wmfocus";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/wm/wmfocus/package.nix b/pkgs/by-name/wm/wmfocus/package.nix
new file mode 100644
index 000000000000..3f4740a37df2
--- /dev/null
+++ b/pkgs/by-name/wm/wmfocus/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  libxcb-keysyms,
+  python3,
+  pkg-config,
+  cairo,
+  expat,
+  libxkbcommon,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "wmfocus";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "svenstaro";
+    repo = "wmfocus";
+    rev = "v${version}";
+    sha256 = "sha256-94MgE2j8HaS8IyzHEDtoqTls2A8xD96v2iAFx9XfMcw=";
+  };
+
+  cargoHash = "sha256-tYzJS/ApjGuvNnGuBEVr54AGcEmDhG9HtirZvtmNslY=";
+
+  nativeBuildInputs = [
+    python3
+    pkg-config
+  ];
+  buildInputs = [
+    cairo
+    expat
+    libxkbcommon
+    libxcb-keysyms
+  ];
+
+  # For now, this is the only available featureset. This is also why the file is
+  # in the i3 folder, even though it might be useful for more than just i3
+  # users.
+  buildFeatures = [ "i3" ];
+
+  meta = {
+    description = "Visually focus windows by label";
+    mainProgram = "wmfocus";
+    homepage = "https://github.com/svenstaro/wmfocus";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fadf807cd137..1a61bae6dc97 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9505,8 +9505,6 @@ with pkgs;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
-  wmfocus = callPackage ../applications/window-managers/i3/wmfocus.nix { };
-
   ikiwiki = callPackage ../applications/misc/ikiwiki {
     inherit
       (perlPackages.override {
