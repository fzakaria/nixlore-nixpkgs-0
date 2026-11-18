From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iottack: init at 0.2.6
Date: Wed, 18 Nov 2026 01:24:25 +0000
Message-ID: <589713.patch.0d92c993af84@nixpkgs.nixlore.dev>
In-Reply-To: <589713@nixpkgs.nixlore.dev>
References: <589713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589713/commits/0d92c993af8479ea1061f91a2f6270a7d4d1f139
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Framework for testing common IoT protocols and IoT implementations

https://github.com/inradii/iottack
---
 pkgs/by-name/io/iottack/package.nix | 68 +++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/io/iottack/package.nix

diff --git a/pkgs/by-name/io/iottack/package.nix b/pkgs/by-name/io/iottack/package.nix
new file mode 100644
index 000000000000..e45cf1674dbe
--- /dev/null
+++ b/pkgs/by-name/io/iottack/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  aws-lc,
+  dbus,
+  fetchFromGitHub,
+  glib,
+  libsigrok,
+  libsigrokdecode,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "iottack";
+  version = "0.2.6";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "inradii";
+    repo = "iottack";
+    tag = finalAttrs.version;
+    hash = "sha256-MywvMN24b1yLhAa6YJw2nX5e8T6ht+Ar+PyB6d9NB4s=";
+  };
+
+  cargoHash = "sha256-lV1Q386TW2Y8n3nZFcX0kxujyLjJBRfRsWmZs/xswq0=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    aws-lc
+    dbus
+    glib
+    libsigrok
+    libsigrokdecode
+  ];
+
+  # libsigrok-sys build script searches for LD_LIBRARY_PATH instead of using pkg-config
+  preBuild = ''
+    export LD_LIBRARY_PATH=${
+      lib.makeLibraryPath [
+        libsigrok
+        libsigrokdecode
+      ]
+    }
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Framework for testing common IoT protocols and IoT implementations";
+    homepage = "https://github.com/inradii/iottack";
+    changelog = "https://github.com/inradii/iottack/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "iottack";
+    platforms = lib.platforms.linux;
+  };
+})
