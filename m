From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libs-av: init at 0-unstable-2026-07-27
Date: Mon, 24 Aug 2026 04:38:07 +0000
Message-ID: <555946.patch.78885d8d4fa8@nixpkgs.nixlore.dev>
In-Reply-To: <555946@nixpkgs.nixlore.dev>
References: <555946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555946/commits/78885d8d4fa828867e51413815d852c878e53f0f
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libs-av/package.nix | 54 +++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/li/libs-av/package.nix

diff --git a/pkgs/by-name/li/libs-av/package.nix b/pkgs/by-name/li/libs-av/package.nix
new file mode 100644
index 000000000000..f6ff719c3924
--- /dev/null
+++ b/pkgs/by-name/li/libs-av/package.nix
@@ -0,0 +1,54 @@
+{
+  clangStdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  gnustep-make,
+  gnustep-back,
+  gnustep-base,
+  lib,
+  withGershwinPatches ? false,
+  wrapGNUstepAppsHook,
+}:
+
+clangStdenv.mkDerivation (finalAttrs: {
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  pname = "libs-av";
+  version = "0-unstable-2026-07-27";
+
+  src = fetchFromGitHub {
+    owner = "gnustep";
+    repo = "libs-av";
+    rev = "26566e25043ffc354364a9a5ff2c69252f81d404";
+    hash = "sha256-vy8zhSxsZ+G/sCPu0yTtLLb+lgbLPMW3xXq7sXFhyRo=";
+  };
+
+  nativeBuildInputs = [
+    wrapGNUstepAppsHook
+    gnustep-make
+    gnustep-base
+  ];
+
+  buildInputs = [
+    gnustep-back
+  ];
+
+  patches = lib.optionals withGershwinPatches [
+    (fetchpatch {
+      name = "metadata.patch";
+      url = "https://raw.githubusercontent.com/gershwin-desktop/gershwin-developer/81bd1c3269819bc889701ec3674b7def892db5be/Library/Patches/libs-av-metadata.patch";
+      sha256 = "sha256-SUEJGQGy/eSNzuWgX+uEwBMn5GvfzWJZA1XhW7xjkh8=";
+    })
+  ];
+
+  meta = {
+    homepage = "https://github.com/gnustep/libs-av";
+    description = "A GNUstep implementation of the AVFoundation library, based on FFmpeg";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      OulipianSummer
+    ];
+  };
+  platforms = lib.platforms.linux;
+})
