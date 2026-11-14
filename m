From: "socatlolmeow" <socatlol@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] driftmusic: init at 1.7.0
Date: Sat, 14 Nov 2026 11:30:41 +0000
Message-ID: <588092.patch.c001d95e26aa@nixpkgs.nixlore.dev>
In-Reply-To: <588092@nixpkgs.nixlore.dev>
References: <588092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588092/commits/c001d95e26aae0cb038d03cbf6412805b2f75144
X-GitHub-Login: socatlolmeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/driftmusic/package.nix | 45 ++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/dr/driftmusic/package.nix

diff --git a/pkgs/by-name/dr/driftmusic/package.nix b/pkgs/by-name/dr/driftmusic/package.nix
new file mode 100644
index 000000000000..8121e40aee23
--- /dev/null
+++ b/pkgs/by-name/dr/driftmusic/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  mpv,
+  yt-dlp,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "driftmusic";
+  version = "1.7.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "socatlolmeow";
+    repo = "drift";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GAKe6EFF5s3i5wkiCLddqxvliKN9IzHghlmpBnUGi5I=";
+  };
+
+  cargoHash = "sha256-otMU12RyrNCFNcyYox5EVjFLsXiZpbwIX8NXQWI6DIU=";
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/drift \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          mpv
+          yt-dlp
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Music streaming client for YouTube Music with Vim keybinds";
+    homepage = "https://github.com/socatlolmeow/drift";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "drift";
+    maintainers = with lib.maintainers; [ socat ];
+    platforms = lib.platforms.linux;
+  };
+})
