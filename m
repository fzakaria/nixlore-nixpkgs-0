From: "AhmedAmrNabil" <ahmedamr24680@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gpu-screen-recorder-notification: init at 1.3.4
Date: Sun, 16 Aug 2026 15:15:17 +0000
Message-ID: <553352.patch.0a66e7807f7b@nixpkgs.nixlore.dev>
In-Reply-To: <553352@nixpkgs.nixlore.dev>
References: <553352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553352/commits/0a66e7807f7bd50c18ada37bef158c8c8566d267
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1ee6dd7581c409048a31f354d86a90ef39709a6e)
---
 .../package.nix                               | 79 +++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix

diff --git a/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
new file mode 100644
index 000000000000..702314da9e71
--- /dev/null
+++ b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
@@ -0,0 +1,79 @@
+{
+  fetchgit,
+  gitUpdater,
+  gsettings-desktop-schemas,
+  lib,
+  libglvnd,
+  libx11,
+  libxext,
+  libxkbcommon,
+  libxrandr,
+  libxrender,
+  makeWrapper,
+  meson,
+  ninja,
+  pango,
+  pkg-config,
+  stdenv,
+  wayland-scanner,
+  wayland,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gpu-screen-recorder-notification";
+  version = "1.3.4";
+
+  src = fetchgit {
+    url = "https://repo.dec05eba.com/gpu-screen-recorder-notification";
+    tag = finalAttrs.version;
+    hash = "sha256-rGredPrTda6/3pG4+0k6fHr4fRSVCRvTC/+sRFytrWo=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    makeWrapper
+    wayland-scanner
+  ];
+
+  depsBuildBuild = [ pkg-config ];
+
+  buildInputs = [
+    libglvnd
+    pango
+    libx11
+    libxrandr
+    libxrender
+    libxkbcommon
+    libxext
+    wayland
+    gsettings-desktop-schemas
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  mesonBuildType = "release";
+
+  postInstall = ''
+    wrapProgram "$out/bin/gsr-notify" \
+      --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libglvnd ]}"
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Notification in the style of ShadowPlay";
+    homepage = "https://git.dec05eba.com/gpu-screen-recorder-notification/about";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "gsr-notify";
+    maintainers = with lib.maintainers; [
+      AhmedAmr
+      keenanweaver
+    ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
