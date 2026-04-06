From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminal-oscilloscope: init at 0.1.0-unstable-2026-04-07
Date: Mon, 06 Apr 2026 10:09:41 +0000
Message-ID: <507228.patch.b301b4cccbf2@nixpkgs.nixlore.dev>
In-Reply-To: <507228@nixpkgs.nixlore.dev>
References: <507228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507228/commits/b301b4cccbf2a314743e46a42abdcb65ccb41171
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
---
 .../te/terminal-oscilloscope/lock.json        | 14 +++++++
 .../te/terminal-oscilloscope/package.nix      | 39 +++++++++++++++++++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/te/terminal-oscilloscope/lock.json
 create mode 100644 pkgs/by-name/te/terminal-oscilloscope/package.nix

diff --git a/pkgs/by-name/te/terminal-oscilloscope/lock.json b/pkgs/by-name/te/terminal-oscilloscope/lock.json
new file mode 100644
index 000000000000..1dde781c53c3
--- /dev/null
+++ b/pkgs/by-name/te/terminal-oscilloscope/lock.json
@@ -0,0 +1,14 @@
+{
+  "depends": [
+    {
+      "method": "fetchzip",
+      "packages": ["illwill"],
+      "path": "",
+      "rev": "v0.4.1",
+      "sha256": "0hiic5yjsaw6sgl1jzmfpm5g6a5ckzmd29c3pzg30glchn2g94sk",
+      "srcDir": "",
+      "subDir": "",
+      "url": "https://github.com/johnnovak/illwill/archive/v0.4.1.tar.gz"
+    }
+  ]
+}
diff --git a/pkgs/by-name/te/terminal-oscilloscope/package.nix b/pkgs/by-name/te/terminal-oscilloscope/package.nix
new file mode 100644
index 000000000000..a3ab336c228b
--- /dev/null
+++ b/pkgs/by-name/te/terminal-oscilloscope/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildNimPackage,
+  fetchFromGitHub,
+  makeWrapper,
+  ffmpeg,
+  wireplumber,
+}:
+
+buildNimPackage (finalAttrs: {
+  pname = "terminal-oscilloscope";
+  version = "0.1.0-unstable-2026-04-07";
+
+  src = fetchFromGitHub {
+    owner = "rolandnsharp";
+    repo = "terminal-oscilloscope";
+    rev = "f2a94befaa4b9de1c01a410f132e08032b447844";
+    hash = "sha256-L1/1Hg7ig286KbNuo9ED5mJxpUIVBFdH5KHnVdBm390=";
+  };
+
+  lockFile = ./lock.json;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/osc \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ ffmpeg ]}" \
+      --prefix PATH : "${lib.makeBinPath [ wireplumber ]}"
+  '';
+
+  meta = {
+    description = "Terminal oscilloscope with CRT phosphor physics";
+    homepage = "https://github.com/rolandnsharp/terminal-oscilloscope";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sophronesis ];
+    platforms = lib.platforms.linux;
+    mainProgram = "osc";
+  };
+})
