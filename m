From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/43] twitch-chat-downloader: migrate to by-name
Date: Mon, 11 May 2026 22:15:48 +0000
Message-ID: <519173.patch.638e1d8c1cb7@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/638e1d8c1cb78c82b7b6cfb9eee0c7f636b1cf54
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/twitch-chat-downloader/default.nix   | 49 -------------------
 .../tw/twitch-chat-downloader/package.nix     | 46 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 46 insertions(+), 53 deletions(-)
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
index 000000000000..fcf4eb33695d
--- /dev/null
+++ b/pkgs/by-name/tw/twitch-chat-downloader/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "twitch-chat-downloader";
+  version = "2.5.5";
+  format = "setuptools";
+
+  # NOTE: Using maintained fork because upstream has stopped working, and it has
+  # not been updated in a while.
+  # https://github.com/PetterKraabol/Twitch-Chat-Downloader/issues/142
+  src = fetchFromGitHub {
+    owner = "TheDrHax";
+    repo = "twitch-chat-downloader";
+    rev = version;
+    hash = "sha256-9wIp0uttVBOdexOMb8VvpUEEdZ97SGSlZcFQ4jM/tqM=";
+  };
+
+  postPatch = ''
+    # Update client ID for Twitch changes
+    # See: <https://github.com/TheDrHax/Twitch-Chat-Downloader/pull/16>
+    substituteInPlace tcd/example.settings.json \
+      --replace-fail jzkbprff40iqj646a697cyrvl0zt2m6 kd1unb4b3q4t58fwlpcbzcbnm76a8fp
+  '';
+
+  propagatedBuildInputs = [
+    python3Packages.iso8601
+    python3Packages.progressbar2
+    python3Packages.requests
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
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 669ec606e400..91adf946570c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3329,10 +3329,6 @@ with pkgs;
 
   ttfautohint-nox = ttfautohint.override { enableGUI = false; };
 
-  twitch-chat-downloader =
-    python3Packages.callPackage ../applications/misc/twitch-chat-downloader
-      { };
-
   uftraceFull = uftrace.override {
     withLuaJIT = true;
     withPython = true;
