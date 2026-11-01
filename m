From: "ArthurSonzogni" <sonzogniarthur@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rtxui: init at 0.1.5
Date: Sun, 01 Nov 2026 10:28:13 +0000
Message-ID: <581701.patch.59791dc35da5@nixpkgs.nixlore.dev>
In-Reply-To: <581701@nixpkgs.nixlore.dev>
References: <581701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581701/commits/59791dc35da5c5e70d2eadfb4b80a0d6efb1fd27
X-GitHub-Login: ArthurSonzogni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/rt/rtxui/package.nix | 42 +++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/rt/rtxui/package.nix

diff --git a/pkgs/by-name/rt/rtxui/package.nix b/pkgs/by-name/rt/rtxui/package.nix
new file mode 100644
index 000000000000..4912b862a16e
--- /dev/null
+++ b/pkgs/by-name/rt/rtxui/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rtxui";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "ArthurSonzogni";
+    repo = "RTXUI";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-q/3w8VELneFvzBbzmIVoAlJZXhCmC1ek2QPIRAptIlk=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "RTXUI_BUILD_TESTS" false)
+    (lib.cmakeBool "RTXUI_BUILD_EXAMPLES" false)
+  ];
+
+  meta = {
+    homepage = "https://github.com/ArthurSonzogni/RTXUI";
+    changelog = "https://github.com/ArthurSonzogni/RTXUI/releases/tag/v${finalAttrs.version}";
+    description = "C++ terminal user interfaces built from HTML templates, CSS and reactive state";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ arthursonzogni ];
+    platforms = lib.platforms.unix;
+  };
+})
