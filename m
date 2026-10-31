From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] openttd-jgrpp: modernize
Date: Sat, 31 Oct 2026 03:58:23 +0000
Message-ID: <581254.patch.f5511f884113@nixpkgs.nixlore.dev>
In-Reply-To: <581254@nixpkgs.nixlore.dev>
References: <581254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581254/commits/f5511f88411397129b043d1ea93cadac39fb0088
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd-jgrpp/package.nix | 61 ++++++++++++-----------
 1 file changed, 31 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/op/openttd-jgrpp/package.nix b/pkgs/by-name/op/openttd-jgrpp/package.nix
index a47353de2cfd..f45e9399fb9d 100644
--- a/pkgs/by-name/op/openttd-jgrpp/package.nix
+++ b/pkgs/by-name/op/openttd-jgrpp/package.nix
@@ -6,39 +6,40 @@
   zstd,
 }:
 
-openttd.overrideAttrs (oldAttrs: rec {
-  pname = "openttd-jgrpp";
-  version = "0.73.5";
+openttd.overrideAttrs (
+  finalAttrs: oldAttrs: {
+    pname = "openttd-jgrpp";
+    version = "0.73.5";
 
-  src = fetchFromGitHub {
-    owner = "JGRennison";
-    repo = "OpenTTD-patches";
-    rev = "jgrpp-${version}";
-    hash = "sha256-V5o2hkk2QNXy6GcmV6nuVuBQQfHdRLZhrW35VEasuF8=";
-  };
-  patches = [ ];
+    src = fetchFromGitHub {
+      owner = "JGRennison";
+      repo = "OpenTTD-patches";
+      tag = "jgrpp-${finalAttrs.version}";
+      hash = "sha256-V5o2hkk2QNXy6GcmV6nuVuBQQfHdRLZhrW35VEasuF8=";
+    };
 
-  buildInputs = oldAttrs.buildInputs ++ [ zstd ];
+    buildInputs = oldAttrs.buildInputs ++ [ zstd ];
 
-  buildFlags = [
-    "all"
-    "openttd_test"
-  ];
+    buildFlags = [
+      "all"
+      "openttd_test"
+    ];
 
-  passthru = oldAttrs.passthru // {
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--version-regex"
-        "jgrpp-(.*)"
-      ];
+    passthru = oldAttrs.passthru // {
+      updateScript = nix-update-script {
+        extraArgs = [
+          "--version-regex"
+          "jgrpp-(.*)"
+        ];
+      };
     };
-  };
-
-  meta = {
-    homepage = "https://github.com/JGRennison/OpenTTD-patches";
-    changelog = "https://github.com/JGRennison/OpenTTD-patches/blob/jgrpp-${version}/jgrpp-changelog.md";
-    mainProgram = "openttd";
-    maintainers = with lib.maintainers; [ artifycz ];
-  };
 
-})
+    meta = oldAttrs.meta // {
+      description = "OpenTTD with JGR's patch pack";
+      homepage = "https://github.com/JGRennison/OpenTTD-patches";
+      changelog = "https://github.com/JGRennison/OpenTTD-patches/blob/${finalAttrs.src.tag}/jgrpp-changelog.md";
+      maintainers = with lib.maintainers; [ artifycz ];
+      downloadPage = "https://github.com/JGRennison/OpenTTD-patches/releases";
+    };
+  }
+)
