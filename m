From: "AnnoyingRains" <annoyingrain5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] _3beans: init at 0-unstable-2026-06-17
Date: Fri, 05 Jun 2026 10:42:16 +0000
Message-ID: <528345.patch.250a5883bf28@nixpkgs.nixlore.dev>
In-Reply-To: <528345@nixpkgs.nixlore.dev>
References: <528345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528345/commits/250a5883bf2833a77d29d3d2cb1165038e25ffb2
X-GitHub-Login: AnnoyingRain5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_3beans/package.nix | 51 +++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/_3/_3beans/package.nix

diff --git a/pkgs/by-name/_3/_3beans/package.nix b/pkgs/by-name/_3/_3beans/package.nix
new file mode 100644
index 000000000000..79d18886b412
--- /dev/null
+++ b/pkgs/by-name/_3/_3beans/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libepoxy,
+  wxwidgets_3_3,
+  wrapGAppsHook3,
+  portaudio,
+  pkg-config,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "3beans";
+  version = "0-unstable-2026-06-17";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Hydr8gon";
+    repo = "3Beans";
+    rev = "2fc156ca6e2067ac8e66fcb17052f05b163c36d8";
+    hash = "sha256-DwzHZ/hM+dJUzKT4DGxD50vK+a54JbYyusO2LtpJATo=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    wxwidgets_3_3
+    wrapGAppsHook3
+  ];
+  buildInputs = [
+    libepoxy
+    portaudio
+  ];
+
+  makeFlags = [
+    "DESTDIR=$(out)"
+  ];
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    description = "Low-level 3DS emulator";
+    homepage = "https://github.com/Hydr8gon/3Beans";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    mainProgram = "3beans";
+    maintainers = with lib.maintainers; [ annoyingrains ];
+  };
+})
