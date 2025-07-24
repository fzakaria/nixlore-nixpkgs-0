From: "m-saghir" <m.m.b.saghir@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] shapr3d: init at 5.910.0.9193
Date: Thu, 24 Jul 2025 03:23:45 +0000
Message-ID: <427948.patch.c6e5dfbd938d@nixpkgs.nixlore.dev>
In-Reply-To: <427948@nixpkgs.nixlore.dev>
References: <427948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427948/commits/c6e5dfbd938de70c910478836f76d115ec27ee31
X-GitHub-Login: m-saghir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shapr3d: suggestions for init
---
 pkgs/by-name/sh/shapr3d/package.nix | 46 +++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/sh/shapr3d/package.nix

diff --git a/pkgs/by-name/sh/shapr3d/package.nix b/pkgs/by-name/sh/shapr3d/package.nix
new file mode 100644
index 000000000000..9ce66c5683f0
--- /dev/null
+++ b/pkgs/by-name/sh/shapr3d/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchurl,
+  stdenv,
+  undmg,
+}:
+let
+  inherit (stdenv.hostPlatform) system;
+  unsupported = throw "Shapr3D doesn't support ${system}";
+  identifier = "5.910.0.9193";
+  url =
+    {
+      aarch64-darwin = fetchurl {
+        url = "https://download.shapr3d.com/mac/Shapr3D-${identifier}.dmg";
+        hash = "sha256-aCxANPRSe/biEZVL2fHOHt1h7b2vMDwafuaU9NHoy5Q=";
+      };
+    }
+    .${system} or unsupported;
+in
+stdenv.mkDerivation {
+  pname = "shapr3d";
+  version = identifier;
+  src = url;
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = "Shapr3D.app";
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/Applications/Shapr3D.app
+    cp -R . $out/Applications/Shapr3D.app
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://www.shapr3d.com";
+    description = "modeling software geared towards Apple devices";
+    license = lib.licenses.unfree;
+    platforms = [ "aarch64-darwin" ];
+    maintainers = with lib.maintainers; [
+      m-saghir
+    ];
+    changelog = "https://support.shapr3d.com/hc/en-us/articles/7770045712540-Shapr3D-release-updates";
+  };
+}
