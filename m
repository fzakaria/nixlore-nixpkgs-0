From: "ByteMe6" <tsapiy.yurka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trackfetch: init at 2.0.0
Date: Thu, 08 Oct 2026 10:26:01 +0000
Message-ID: <571675.patch.8b812a8563a5@nixpkgs.nixlore.dev>
In-Reply-To: <571675@nixpkgs.nixlore.dev>
References: <571675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571675/commits/8b812a8563a57fb92797be457172494d870fdbd6
X-GitHub-Login: ByteMe6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/tr/trackfetch/package.nix | 78 ++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/tr/trackfetch/package.nix

diff --git a/pkgs/by-name/tr/trackfetch/package.nix b/pkgs/by-name/tr/trackfetch/package.nix
new file mode 100644
index 000000000000..7ab7845400eb
--- /dev/null
+++ b/pkgs/by-name/tr/trackfetch/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  runCommand,
+  nix-update-script,
+  ffmpeg,
+  deno,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "trackfetch";
+  version = "2.0.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ByteMe6";
+    repo = "trackfetch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2GeahYP1DPb9joGYPs5ls3c/j6af7ufgX/YoOL+Abv4=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    mutagen
+    requests
+    spotipy
+    yt-dlp
+  ];
+
+  # trackfetch runs these as external programs.
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      python3Packages.yt-dlp
+      ffmpeg
+      deno
+    ])
+  ];
+
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "trackfetch" ];
+
+  passthru = {
+    tests = {
+      help = runCommand "trackfetch-test-help" { } ''
+        ${lib.getExe finalAttrs.finalPackage} --help | tee $out
+        grep -q "usage: trackfetch" $out
+      '';
+
+      missing-credentials = runCommand "trackfetch-test-missing-credentials" { } ''
+        echo "Artist - Title" > songs.txt
+        if ${lib.getExe finalAttrs.finalPackage} songs.txt -o out > log 2>&1; then
+          echo "trackfetch succeeded without Spotify credentials" >&2
+          exit 1
+        fi
+        grep -q "Spotify credentials not found" log
+        cp log $out
+      '';
+    };
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Turn a text file of songs into tagged MP3s using Spotify metadata and YouTube audio";
+    homepage = "https://github.com/ByteMe6/trackfetch";
+    changelog = "https://github.com/ByteMe6/trackfetch/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ByteMe6 ];
+    mainProgram = "trackfetch";
+  };
+})
