From: "Alexandru Tocar" <65486851+alexandrutocar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonicradio: init at 0.7.4
Date: Sun, 27 Jul 2025 14:29:09 +0000
Message-ID: <428849.patch.3ee9c6410590@nixpkgs.nixlore.dev>
In-Reply-To: <428849@nixpkgs.nixlore.dev>
References: <428849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428849/commits/3ee9c6410590657c16c5b3c2bb0e5cef926b0bd7
X-GitHub-Login: alexandrutocar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonicradio/package.nix | 75 ++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/so/sonicradio/package.nix

diff --git a/pkgs/by-name/so/sonicradio/package.nix b/pkgs/by-name/so/sonicradio/package.nix
new file mode 100644
index 000000000000..27c72469ce92
--- /dev/null
+++ b/pkgs/by-name/so/sonicradio/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeDesktopItem,
+  copyDesktopItems,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "sonicradio";
+
+  version = "0.7.4";
+
+  src = fetchFromGitHub {
+    owner = "dancnb";
+    repo = "sonicradio";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lkozjRq5sRLZoGrm0hVk465NjAShwIwcN1uEkIxiaOE=";
+  };
+
+  vendorHash = "sha256-qjaOUXS8bolwlEJXk8xr8wVf7hru1apjTsr2U6tFb0U=";
+
+  nativeBuildInputs = [
+    copyDesktopItems
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "SonicRadio";
+      exec = "sonicradio";
+      terminal = true;
+      comment = finalAttrs.meta.description;
+      desktopName = "Sonic Radio";
+      genericName = "Terminal Radio Player";
+      categories = [
+        "AudioVideo"
+        "Audio"
+        "ConsoleOnly"
+      ];
+      keywords = [
+        "Radio"
+        "TUI"
+        "Internet"
+        "Streaming"
+      ];
+    })
+  ];
+
+  # Tests require music player binaries and networking
+  doCheck = false;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "TUI radio player making use of Radio Browser API and Bubbletea";
+    homepage = "https://github.com/dancnb/sonicradio";
+    changelog = "https://github.com/dancnb/sonicradio/releases/tag/v${finalAttrs.version}";
+    mainProgram = "sonicradio";
+    longDescription = ''
+      A stylish TUI radio player making use of Radio Browser API and Bubbletea.
+      Sonicplayer requires mpv, ffplay (ffmpeg), vlc, mplayer or mpd installed.
+    '';
+    license = lib.licenses.mit;
+    platforms = with lib.platforms; linux ++ darwin ++ windows;
+    maintainers = with lib.maintainers; [ alexandrutocar ];
+  };
+})
