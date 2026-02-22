From: "Moon Burst" <MoonBurstPlays@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kripton-gtk-theme: init at 0-unstable-2026-02-16
Date: Sun, 22 Feb 2026 15:30:44 +0000
Message-ID: <493067.patch.9283694d22ff@nixpkgs.nixlore.dev>
In-Reply-To: <493067@nixpkgs.nixlore.dev>
References: <493067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493067/commits/9283694d22ff424a3a0d1e05f47ca90fdb7a7ea2
X-GitHub-Login: MoonBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kripton-gtk-theme/package.nix | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/kr/kripton-gtk-theme/package.nix

diff --git a/pkgs/by-name/kr/kripton-gtk-theme/package.nix b/pkgs/by-name/kr/kripton-gtk-theme/package.nix
new file mode 100644
index 000000000000..a8aaf766e986
--- /dev/null
+++ b/pkgs/by-name/kr/kripton-gtk-theme/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kripton";
+  version = "0-unstable-2026-02-16";
+
+  src = fetchFromGitHub {
+    owner = "EliverLara";
+    repo = "Kripton";
+    rev = "5e0f2e79ea9cc44c01da49457b26ea92924207c6";
+    hash = "sha256-QC3ZgDmqoKiltJ02wP9KdOHmMb6mfGLRW0+YB4e0mms=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/themes/Kripton
+    cp -a ./* $out/share/themes/Kripton
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A dark theme with flat style for GNOME";
+    homepage = "https://github.com/EliverLara/Kripton";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ ];
+    mainProgram = "kripton";
+    platforms = lib.platforms.all;
+  };
+})
