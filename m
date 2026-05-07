From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] twitch-chat-downloader: migrate to by-name
Date: Thu, 07 May 2026 05:40:48 +0000
Message-ID: <517544.patch.7a1876a7ad69@nixpkgs.nixlore.dev>
In-Reply-To: <517544@nixpkgs.nixlore.dev>
References: <517544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517544/commits/7a1876a7ad696acfa616bc9f14cdd97c66367d08
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/twitch-chat-downloader/default.nix   | 49 -------------------
 .../tw/twitch-chat-downloader/package.nix     | 48 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 48 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/applications/misc/twitch-chat-downloader/default.nix
 create mode 100644 pkgs/by-name/tw/twitch-chat-downloader/package.nix

diff --git a/pkgs/applications/misc/twitch-chat-downloader/default.nix b/pkgs/applications/misc/twitch-chat-downloader/default.nix
deleted file mode 100644
index 99c95666de44..000000000000
--- a/pkgs/applications/misc/twitch-chat-downloader/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  iso8601,
-  progressbar2,
-  requests,
-}:
-
-buildPythonApplication rec {
-  pname = "twitch-chat-downloader";
-  version = "2.5.5";
-  format = "setuptools";
-
-  # NOTE: Using maintained fork because upstream has stopped working, and it has
-  # not been updated in a while.
-  # https://github.com/PetterKraabol/Twitch-Chat-Downloader/issues/142
-  src = fetchFromGitHub {
-    owner = "TheDrHax";
-    repo = "twitch-chat-downloader";
-    rev = version;
-    hash = "sha256-9wIp0uttVBOdexOMb8VvpUEEdZ97SGSlZcFQ4jM/tqM=";
-  };
-
-  postPatch = ''
-    # Update client ID for Twitch changes
-    # See: <https://github.com/TheDrHax/Twitch-Chat-Downloader/pull/16>
-    substituteInPlace tcd/example.settings.json \
-      --replace-fail jzkbprff40iqj646a697cyrvl0zt2m6 kd1unb4b3q4t58fwlpcbzcbnm76a8fp
-  '';
-
-  propagatedBuildInputs = [
-    iso8601
-    progressbar2
-    requests
-  ];
-
-  doCheck = false; # no tests
-
-  pythonImportsCheck = [ "tcd" ];
-
-  meta = {
-    description = "Twitch Chat Downloader";
-    mainProgram = "tcd";
-    homepage = "https://github.com/TheDrHax/Twitch-Chat-Downloader";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ assistant ];
-  };
-}
diff --git a/pkgs/by-name/tw/twitch-chat-downloader/package.nix b/pkgs/by-name/tw/twitch-chat-downloader/package.nix
new file mode 100644
index 000000000000..edd59e0c56ca
--- /dev/null
+++ b/pkgs/by-name/tw/twitch-chat-downloader/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "twitch-chat-downloader";
+  version = "2.5.5";
+  pyproject = true;
+
+  # NOTE: Using maintained fork because upstream has stopped working, and it has
+  # not been updated in a while.
+  # https://github.com/PetterKraabol/Twitch-Chat-Downloader/issues/142
+  src = fetchFromGitHub {
+    owner = "TheDrHax";
+    repo = "twitch-chat-downloader";
+    rev = finalAttrs.version;
+    hash = "sha256-9wIp0uttVBOdexOMb8VvpUEEdZ97SGSlZcFQ4jM/tqM=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  postPatch = ''
+    # Update client ID for Twitch changes
+    # See: <https://github.com/TheDrHax/Twitch-Chat-Downloader/pull/16>
+    substituteInPlace tcd/example.settings.json \
+      --replace-fail jzkbprff40iqj646a697cyrvl0zt2m6 kd1unb4b3q4t58fwlpcbzcbnm76a8fp
+  '';
+
+  dependencies = with python3Packages; [
+    iso8601
+    progressbar2
+    requests
+  ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [ "tcd" ];
+
+  meta = {
+    description = "Twitch Chat Downloader";
+    mainProgram = "tcd";
+    homepage = "https://github.com/TheDrHax/Twitch-Chat-Downloader";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ assistant ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b9a43a312e0..7b38eb4b4920 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3276,10 +3276,6 @@ with pkgs;
 
   ttfautohint-nox = ttfautohint.override { enableGUI = false; };
 
-  twitch-chat-downloader =
-    python3Packages.callPackage ../applications/misc/twitch-chat-downloader
-      { };
-
   uftraceFull = uftrace.override {
     withLuaJIT = true;
     withPython = true;
