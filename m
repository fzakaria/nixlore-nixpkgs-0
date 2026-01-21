From: "Reylak" <ANGULO18112008@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phantom: init at 0-unstable-2025-12-22
Date: Wed, 21 Jan 2026 14:35:40 +0000
Message-ID: <482296.patch.88280d0a2128@nixpkgs.nixlore.dev>
In-Reply-To: <482296@nixpkgs.nixlore.dev>
References: <482296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482296/commits/88280d0a212826898917053e1c32b0d8c2f802b2
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phantom/package.nix | 53 +++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ph/phantom/package.nix

diff --git a/pkgs/by-name/ph/phantom/package.nix b/pkgs/by-name/ph/phantom/package.nix
new file mode 100644
index 000000000000..48c1909604c0
--- /dev/null
+++ b/pkgs/by-name/ph/phantom/package.nix
@@ -0,0 +1,53 @@
+{
+  stdenv,
+  fetchFromGitea,
+  qt6,
+  cmark-gfm,
+  cmake,
+  pkg-config,
+  lib,
+}:
+
+stdenv.mkDerivation {
+  pname = "phantom";
+  version = "0.0.0-unstable-2025-12-22";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "ItsZariep";
+    repo = "Phantom";
+    rev = "7bba1e0a2d9b33d881fb999bb543324d14355505";
+    hash = "sha256-KjQX6Hxp4hcRJWRF/CDxZGQtzQqozGWxxHn0VpOzR0U=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    qt6.wrapQtAppsHook
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtwebengine
+    cmark-gfm
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp phantom-qt $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Markdown editor with support for multi-tab";
+    homepage = "https://codeberg.org/ItsZariep/Phantom";
+    license = licenses.gpl3Only;
+    mainProgram = "phantom";
+    platforms = platforms.all;
+    maintainers = with maintainers; [ reylak ];
+  };
+}
