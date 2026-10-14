From: "Frederick Price" <fprice@pricemail.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] non-timeline-xt: init at 2.0.9
Date: Wed, 14 Oct 2026 01:19:52 +0000
Message-ID: <573844.patch.5ae635851f1b@nixpkgs.nixlore.dev>
In-Reply-To: <573844@nixpkgs.nixlore.dev>
References: <573844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573844/commits/5ae635851f1b619d8de6d5c963ede577f162bbed
X-GitHub-Login: rickprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5)
Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/no/non-timeline-xt/package.nix | 89 +++++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/no/non-timeline-xt/package.nix

diff --git a/pkgs/by-name/no/non-timeline-xt/package.nix b/pkgs/by-name/no/non-timeline-xt/package.nix
new file mode 100644
index 000000000000..a2ee38b35f24
--- /dev/null
+++ b/pkgs/by-name/no/non-timeline-xt/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  versionCheckHook,
+  cmake,
+  pkg-config,
+  fltk,
+  libjack2,
+  liblo,
+  libsndfile,
+  cairo,
+  libjpeg,
+  libpng,
+  fontconfig,
+  libxfixes,
+  libxinerama,
+  libxcursor,
+  libxext,
+  libx11,
+  libxft,
+  libxrender,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "non-timeline-xt";
+  version = "2.0.9";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Stazed";
+    repo = "non-timeline-xt";
+    tag = finalAttrs.version;
+    # Pulls in the nonlib/FL submodules this needs (same pinned commits as
+    # non-mixer-xt's copies) instead of hand-fetching and splicing them in.
+    fetchSubmodules = true;
+    hash = "sha256-D4zBaNtJxKR1GHOG1uJVto/3sViektg0v+LF/1UwpA4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    # provides the `fluid` binary that find_package(FLTK) looks for
+    fltk
+  ];
+
+  buildInputs = [
+    fltk
+    libjack2
+    liblo
+    libsndfile
+    cairo
+    libjpeg
+    libpng
+    fontconfig
+    libxfixes
+    libxinerama
+    libxcursor
+    libxext
+    libx11
+    libxft
+    libxrender
+  ];
+
+  cmakeFlags = [ (lib.cmakeBool "NativeOptimizations" false) ];
+
+  # Upstream installs timeline/doc/icon.png as a relative symlink to a
+  # nonexistent share/doc/icons path -- it also still targets the
+  # pre-rebrand "non-timeline.png" filename, not non-timeline-xt.png.
+  postInstall = ''
+    rm "$out/share/doc/non-timeline-xt/icon.png"
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--help";
+
+  meta = {
+    description = "Modular multitrack audio recorder/timeline for JACK (reboot of Non-Timeline/Non-DAW)";
+    homepage = "https://github.com/Stazed/non-timeline-xt";
+    changelog = "https://github.com/Stazed/non-timeline-xt/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.rickprice ];
+    mainProgram = "non-timeline-xt";
+  };
+})
