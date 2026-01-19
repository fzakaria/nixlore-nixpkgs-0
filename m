From: "Reylak" <ANGULO18112008@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phantom: init at 0-unstable-2025-12-22
Date: Mon, 19 Jan 2026 15:35:46 +0000
Message-ID: <481660.patch.404a6df62ffc@nixpkgs.nixlore.dev>
In-Reply-To: <481660@nixpkgs.nixlore.dev>
References: <481660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481660/commits/404a6df62ffcd40e1543e6f19afcf2253fdc5e82
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phantom/package.nix | 52 +++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ph/phantom/package.nix

diff --git a/pkgs/by-name/ph/phantom/package.nix b/pkgs/by-name/ph/phantom/package.nix
new file mode 100644
index 000000000000..f370954f4255
--- /dev/null
+++ b/pkgs/by-name/ph/phantom/package.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  fetchFromGitea,
+  qt6,
+  cmark-gfm,
+  cmake,
+  ninja,
+  lib
+}:
+
+stdenv.mkDerivation {
+  pname = "phantom";
+  version = "0-unstable-2025-12-22";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "ItsZariep";
+    repo = "Phantom";
+    rev = "7bba1e0a2d9b33d881fb999bb543324d14355505";
+    hash = lib.fakeHash;
+  };
+
+  nativeBuildInputs = [
+    qt6.wrapQtAppsHook
+    cmake
+    ninja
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
+    cp sqlauncher $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Multi-tabbed Markdown editor with live preview";
+    homepage = "https://codeberg.org/ItsZariep/Phantom";
+    license = licenses.gpl3Only;
+    mainProgram = "phantom";
+    platforms = platforms.all;
+    maintainers = with maintainers; [ reylak ];
+  };
+}
