From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aasvg: init at 0.5.2
Date: Tue, 10 Feb 2026 04:47:11 +0000
Message-ID: <488951.patch.2fe27d55acac@nixpkgs.nixlore.dev>
In-Reply-To: <488951@nixpkgs.nixlore.dev>
References: <488951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488951/commits/2fe27d55acac079971097cd102a91ee6ee4503bc
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aa/aasvg/package.nix | 40 +++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/aa/aasvg/package.nix

diff --git a/pkgs/by-name/aa/aasvg/package.nix b/pkgs/by-name/aa/aasvg/package.nix
new file mode 100644
index 000000000000..f246283723b5
--- /dev/null
+++ b/pkgs/by-name/aa/aasvg/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "aasvg";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "martinthomson";
+    repo = "aasvg";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Le6ZbJY7ZkqblZx4TkHWIiRKn1foi8jB+rldhu95NQ0=";
+  };
+
+  # the project has no dependencies
+  preInstall = "mkdir node_modules/";
+  forceEmptyCache = true;
+  dontNpmBuild = true;
+
+  npmDepsHash = "sha256-FdVXR2Myit3GiA1/VXzHBRSihKAQlh+Zd1gzSMuYi6c=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Convert ASCII art diagrams into SVG";
+    homepage = "https://github.com/martinthomson/aasvg";
+    platforms = lib.platforms.all;
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ chillcicada ];
+    mainProgram = "aasvg";
+  };
+})
