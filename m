From: "Gus" <58223632+thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shira: init at 1.7.1-unstable-2025-08-31
Date: Mon, 01 Sep 2025 02:53:39 +0000
Message-ID: <439052.patch.0173b5c7aebc@nixpkgs.nixlore.dev>
In-Reply-To: <439052@nixpkgs.nixlore.dev>
References: <439052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439052/commits/0173b5c7aebc72d13b19532ce23f1a18e36728bd
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shira/package.nix | 49 +++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/sh/shira/package.nix

diff --git a/pkgs/by-name/sh/shira/package.nix b/pkgs/by-name/sh/shira/package.nix
new file mode 100644
index 000000000000..4fd7651f10de
--- /dev/null
+++ b/pkgs/by-name/sh/shira/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  ffmpeg,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "shira";
+  version = "1.7.1-unstable-2025-08-31";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "KraXen72";
+    repo = "shira";
+    rev = "a7478efa434597324458441f328c1b2f84c04dbc";
+    hash = "sha256-k15GaOmS0rlQBQldnLo1SzIyCkNQux6P5b7ZG2BIa90=";
+  };
+
+  build-system = [
+    python3Packages.flit-core
+  ];
+
+  dependencies = with python3Packages; [
+    click
+    mediafile
+    pillow
+    python-dateutil
+    requests-cache
+    yt-dlp
+    ytmusicapi
+  ];
+
+  makeWrapperArgs = [
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        ffmpeg
+      ]
+    }"
+  ];
+
+  meta = {
+    description = "Download music from YouTube, YouTube Music and Soundcloud";
+    homepage = "https://github.com/KraXen72/shira/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ thegu5 ];
+    mainProgram = "shiradl";
+  };
+}
