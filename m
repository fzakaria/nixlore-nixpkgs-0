From: "bas" <github.plated100@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] smoked-salmon: init at 0.9.7.4
Date: Fri, 02 Jan 2026 10:20:25 +0000
Message-ID: <476193.patch.ecccee04ca18@nixpkgs.nixlore.dev>
In-Reply-To: <476193@nixpkgs.nixlore.dev>
References: <476193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476193/commits/ecccee04ca18e615c512070e4d22f0e234cdc16e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2e5f95719e8e3c63707185083fa1c6c3fddcd47e)
---
 pkgs/by-name/sm/smoked-salmon/package.nix | 94 +++++++++++++++++++++++
 1 file changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/sm/smoked-salmon/package.nix

diff --git a/pkgs/by-name/sm/smoked-salmon/package.nix b/pkgs/by-name/sm/smoked-salmon/package.nix
new file mode 100644
index 000000000000..9c38d4fbd84c
--- /dev/null
+++ b/pkgs/by-name/sm/smoked-salmon/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  fetchFromGitHub,
+  ffmpeg-headless,
+  flac,
+  lame,
+  mp3val,
+  python3Packages,
+  sox,
+}:
+let
+  runtimeDeps = [
+    ffmpeg-headless
+    flac
+    lame
+    mp3val
+    sox
+  ];
+in
+python3Packages.buildPythonApplication rec {
+  pname = "smoked-salmon";
+  version = "0.9.7.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "smokin-salmon";
+    repo = "smoked-salmon";
+    tag = version;
+    hash = "sha256-JOwqu/Hu7BjYLo3DdL6o+9TI/OQvlgj5Xu8WQ0cujwo=";
+  };
+
+  # Upstream tends to use very narrow version constraints
+  pythonRelaxDeps = true;
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python3Packages; [
+    aiohttp
+    aiohttp-jinja2
+    beautifulsoup4
+    bitstring
+    click
+    deluge-client
+    ffmpeg-python
+    filetype
+    httpx
+    humanfriendly
+    jinja2
+    msgspec
+    musicbrainzngs
+    mutagen
+    pillow
+    platformdirs
+    pycambia
+    pyoxipng
+    pyperclip
+    qbittorrent-api
+    ratelimit
+    requests
+    rich
+    send2trash
+    setuptools
+    torf
+    tqdm
+    transmission-rpc
+    unidecode
+    wheel
+  ];
+
+  makeWrapperArgs = [
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath runtimeDeps)
+  ];
+
+  passthru = {
+    inherit runtimeDeps;
+  };
+
+  meta = {
+    description = "Toolkit for checking, editing and uploading music to Gazelle-based trackers";
+    homepage = "https://github.com/smokin-salmon/smoked-salmon";
+    license = with lib.licenses; [ asl20 ];
+    mainProgram = "salmon";
+    maintainers = with lib.maintainers; [
+      ambroisie
+      undefined-landmark
+    ];
+  };
+}
