From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webview: init at 0.12.0
Date: Thu, 05 Nov 2026 16:41:21 +0000
Message-ID: <583681.patch.73f709f3a884@nixpkgs.nixlore.dev>
In-Reply-To: <583681@nixpkgs.nixlore.dev>
References: <583681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583681/commits/73f709f3a88431a88ab6334452f60ea19485d2c9
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webview/package.nix | 74 +++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/we/webview/package.nix

diff --git a/pkgs/by-name/we/webview/package.nix b/pkgs/by-name/we/webview/package.nix
new file mode 100644
index 000000000000..a925980559f4
--- /dev/null
+++ b/pkgs/by-name/we/webview/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  gtk3,
+  gtk4,
+  webkitgtk_4_1,
+  webkitgtk_6_0,
+  webkitgtkApi ? "4.1",
+}:
+
+let
+  webkitgtkApis = {
+    "4.1" = {
+      toolkit = gtk3;
+      webkitgtk = webkitgtk_4_1;
+    };
+    "6.0" = {
+      toolkit = gtk4;
+      webkitgtk = webkitgtk_6_0;
+    };
+  };
+  selected = webkitgtkApis.${webkitgtkApi};
+
+  useWebkitgtk =
+    !stdenv.hostPlatform.isDarwin && lib.meta.availableOn stdenv.hostPlatform selected.webkitgtk;
+in
+assert lib.assertMsg (webkitgtkApis ? ${webkitgtkApi})
+  "webview: unsupported webkitgtkApi \"${webkitgtkApi}\", expected one of ${lib.concatStringsSep ", " (lib.attrNames webkitgtkApis)}";
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "webview";
+  version = "0.12.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "webview";
+    repo = "webview";
+    tag = finalAttrs.version;
+    hash = "sha256-pmqodl2fIlCNJTZz1U5spW4MpcoMhQt5WFh3+TRny3U=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals useWebkitgtk [
+    selected.toolkit
+    selected.webkitgtk
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "WEBVIEW_BUILD_SHARED_LIBRARY" true)
+    (lib.cmakeBool "WEBVIEW_BUILD_STATIC_LIBRARY" false)
+    (lib.cmakeBool "WEBVIEW_BUILD_TESTS" false)
+    (lib.cmakeBool "WEBVIEW_BUILD_EXAMPLES" false)
+    (lib.cmakeBool "WEBVIEW_BUILD_DOCS" false)
+    (lib.cmakeBool "WEBVIEW_ENABLE_CHECKS" false)
+    (lib.cmakeBool "WEBVIEW_INSTALL_TARGETS" true)
+  ]
+  ++ lib.optional useWebkitgtk (lib.cmakeFeature "WEBVIEW_WEBKITGTK_API" webkitgtkApi);
+
+  meta = {
+    description = "Tiny cross-platform webview library for C/C++";
+    homepage = "https://github.com/webview/webview";
+    license = lib.licenses.mit;
+    platforms = with lib.platforms; linux ++ darwin;
+    maintainers = with lib.maintainers; [ ners ];
+  };
+})
