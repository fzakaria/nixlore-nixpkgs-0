From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stc: init at 5.0
Date: Sat, 24 Jan 2026 19:13:47 +0000
Message-ID: <483439.patch.bff9b4dabe1d@nixpkgs.nixlore.dev>
In-Reply-To: <483439@nixpkgs.nixlore.dev>
References: <483439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483439/commits/bff9b4dabe1d5e86c8a6a759b4bc2a192a750c4c
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

C99 container library with generic and type-safe data structures

https://github.com/stclib/STC
---
 pkgs/by-name/st/stc/package.nix | 70 +++++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/st/stc/package.nix

diff --git a/pkgs/by-name/st/stc/package.nix b/pkgs/by-name/st/stc/package.nix
new file mode 100644
index 000000000000..80e3dff876ad
--- /dev/null
+++ b/pkgs/by-name/st/stc/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  flex,
+  meson,
+  ninja,
+  pkg-config,
+  testers,
+  validatePkgConfig,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "stc";
+  version = "5.0";
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "stclib";
+    repo = "STC";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JiFyJN+hAbzTHqim1i6TJFmKfHlnOfP3yDLCZDE7uqo=";
+  };
+
+  patches = [
+    # Backport pkg-config support and follow-up fixes from upstream.
+    (fetchpatch {
+      url = "https://github.com/stclib/STC/commit/92751b4d04b2d980d640b28bd22a9cd651d77c6a.patch";
+      hash = "sha256-11sE5pS7sqdfCGsGlvajkfgCf+QIkRFp4Js2//kAI3s=";
+    })
+    (fetchpatch {
+      url = "https://github.com/stclib/STC/commit/0fa9ad03516ba0f71b38674f0ec631929368f385.patch";
+      hash = "sha256-e1rhrKaf9fFAmSi8Puo494iG+hAdHZFzyn8IJoKjdAI=";
+    })
+  ];
+
+  postPatch = ''
+    meson rewrite kwargs set project / version '${finalAttrs.version}'
+  '';
+
+  nativeBuildInputs = [
+    flex
+    meson
+    ninja
+    pkg-config
+    validatePkgConfig
+  ];
+
+  doCheck = true;
+
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+    versionCheck = true;
+  };
+
+  meta = {
+    description = "C99 container library with generic and type-safe data structures";
+    homepage = "https://github.com/stclib/STC";
+    changelog = "https://github.com/stclib/STC/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anthonyroussel ];
+    pkgConfigModules = [ "stc" ];
+  };
+})
