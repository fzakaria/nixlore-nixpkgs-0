From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] obs-aitum-stream-suite: init at 1.2.6
Date: Sun, 06 Dec 2026 17:28:39 +0000
Message-ID: <598381.patch.c53461de661f@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/c53461de661f41e9bbb9b822035404219d75a250
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-aitum-stream-suite/package.nix        | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-aitum-stream-suite/package.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-aitum-stream-suite/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-aitum-stream-suite/package.nix
new file mode 100644
index 000000000000..83d230d52494
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-aitum-stream-suite/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  curl,
+  obs-studio,
+  qt6,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-aitum-stream-suite";
+  version = "1.2.6";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Aitum";
+    repo = "obs-aitum-stream-suite";
+    tag = finalAttrs.version;
+    hash = "sha256-d+fOj3LGKRlqK3gGZ8qrdVl3uaIC3ViGedUfs7VlsFQ=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    curl
+    obs-studio
+    qt6.qtbase
+  ];
+
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_OUT_OF_TREE" true)
+  ];
+
+  postInstall = ''
+    rm -rf $out/data
+    rm -rf $out/obs-plugins
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Aitum Stream Suite plugin for OBS Studio";
+    homepage = "https://github.com/Aitum/obs-aitum-stream-suite";
+    maintainers = with lib.maintainers; [ mistyttm ];
+    license = lib.licenses.gpl2Plus;
+    inherit (obs-studio.meta) platforms;
+  };
+})
