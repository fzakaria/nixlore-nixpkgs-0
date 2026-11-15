From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wxinspector: init at 1.0.0
Date: Sun, 15 Nov 2026 09:22:47 +0000
Message-ID: <588520.patch.1027de0df42f@nixpkgs.nixlore.dev>
In-Reply-To: <588520@nixpkgs.nixlore.dev>
References: <588520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588520/commits/1027de0df42f9950ea7998671460568d07e3ef9f
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Runtime widget/layout inspector for wxWidgets applications.
https://github.com/Noisyfox/wxInspector

Needed by orca-slicer 2.5.0.
---
 pkgs/by-name/wx/wxinspector/package.nix | 48 +++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/wx/wxinspector/package.nix

diff --git a/pkgs/by-name/wx/wxinspector/package.nix b/pkgs/by-name/wx/wxinspector/package.nix
new file mode 100644
index 000000000000..c2af0e28e7be
--- /dev/null
+++ b/pkgs/by-name/wx/wxinspector/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  gtk3,
+  wxwidgets_3_3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wxinspector";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "Noisyfox";
+    repo = "wxInspector";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AQbV2vAGJXatAXwLAxhWVXTdKqxj2v0THexQyKbroJw=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    # FindwxWidgets runs wx-config
+    wxwidgets_3_3
+  ];
+
+  buildInputs = [
+    gtk3
+    wxwidgets_3_3
+  ];
+
+  # Upstream only builds a static library; consumers may link it into shared objects
+  cmakeFlags = [ (lib.cmakeBool "CMAKE_POSITION_INDEPENDENT_CODE" true) ];
+
+  meta = {
+    description = "Runtime widget and layout inspector for wxWidgets applications";
+    homepage = "https://github.com/Noisyfox/wxInspector";
+    license = lib.licenses.wxWindowsException31;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+
+  __structuredAttrs = true;
+})
