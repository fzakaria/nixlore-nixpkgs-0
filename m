From: "Jan-Niklas Burfeind" <git@aiyionpri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nordlicht: init at 0.4.5
Date: Fri, 03 Oct 2025 02:10:10 +0000
Message-ID: <448121.patch.ed83cc4006ce@nixpkgs.nixlore.dev>
In-Reply-To: <448121@nixpkgs.nixlore.dev>
References: <448121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448121/commits/ed83cc4006cebb0dae85b04c69731b945d7c0ad4
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nordlicht/package.nix | 51 +++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/no/nordlicht/package.nix

diff --git a/pkgs/by-name/no/nordlicht/package.nix b/pkgs/by-name/no/nordlicht/package.nix
new file mode 100644
index 000000000000..6e6da0284c2d
--- /dev/null
+++ b/pkgs/by-name/no/nordlicht/package.nix
@@ -0,0 +1,51 @@
+{
+  cmake,
+  fetchFromGitHub,
+  ffmpeg_4,
+  help2man,
+  lib,
+  popt,
+  stdenv,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nordlicht";
+  version = "0.4.5";
+
+  src = fetchFromGitHub {
+    owner = "nordlicht";
+    repo = "nordlicht";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Pdr9ggJxFeEdZcKnFvfmJ8u3Ejo4G6tRnBHg/d0/xZA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    help2man
+  ];
+
+  buildInputs = [
+    ffmpeg_4
+    popt
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  meta = {
+    description = "Create colorful timebars from video and audio files";
+    homepage = "https://nordlicht.github.io/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ aiyion ];
+    mainProgram = "nordlicht";
+  };
+})
