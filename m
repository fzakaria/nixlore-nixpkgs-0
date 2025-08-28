From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.whisperx: fix by relaxing ctranslate2 dependency
Date: Thu, 28 Aug 2025 10:50:21 +0000
Message-ID: <437881.patch.6f8dee5d3c6b@nixpkgs.nixlore.dev>
In-Reply-To: <437881@nixpkgs.nixlore.dev>
References: <437881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437881/commits/6f8dee5d3c6be313f12e77f69d4213b8fa7feff3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/whisperx/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/whisperx/default.nix b/pkgs/development/python-modules/whisperx/default.nix
index 72883f63cf76..e6ad813d8e33 100644
--- a/pkgs/development/python-modules/whisperx/default.nix
+++ b/pkgs/development/python-modules/whisperx/default.nix
@@ -67,10 +67,14 @@ buildPythonPackage rec {
       '"ffmpeg"' '"${lib.getExe ffmpeg}"'
   '';
 
-  # > Checking runtime dependencies for whisperx-3.3.2-py3-none-any.whl
-  # >   - faster-whisper==1.1.0 not satisfied by version 1.1.1
-  # This has been updated on main, so we expect this clause to be removed upon the next update.
-  pythonRelaxDeps = [ "faster-whisper" ];
+  pythonRelaxDeps = [
+    # > Checking runtime dependencies for whisperx-3.3.2-py3-none-any.whl
+    # >   - faster-whisper==1.1.0 not satisfied by version 1.1.1
+    # This has been updated on main, so we expect this clause to be removed upon the next update.
+    "faster-whisper"
+
+    "ctranslate2"
+  ];
 
   # Import check fails due on `aarch64-linux` ONLY in the sandbox due to onnxruntime
   # not finding its default logger, which then promptly segfaults.
