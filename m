From: "Assistant" <assistant.moetron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twitch-chat-downloader: 2.5.5 -> 2.5.6
Date: Mon, 23 Nov 2026 13:30:18 +0000
Message-ID: <592125.patch.acb8a5938fa7@nixpkgs.nixlore.dev>
In-Reply-To: <592125@nixpkgs.nixlore.dev>
References: <592125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592125/commits/acb8a5938fa7024234f4fe207595773ce5c19963
X-GitHub-Login: Assistant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twitch-chat-downloader/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/tw/twitch-chat-downloader/package.nix b/pkgs/by-name/tw/twitch-chat-downloader/package.nix
index edd59e0c56ca..dccd638ee930 100644
--- a/pkgs/by-name/tw/twitch-chat-downloader/package.nix
+++ b/pkgs/by-name/tw/twitch-chat-downloader/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "twitch-chat-downloader";
-  version = "2.5.5";
+  version = "2.5.6";
   pyproject = true;
 
   # NOTE: Using maintained fork because upstream has stopped working, and it has
@@ -16,18 +16,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "TheDrHax";
     repo = "twitch-chat-downloader";
     rev = finalAttrs.version;
-    hash = "sha256-9wIp0uttVBOdexOMb8VvpUEEdZ97SGSlZcFQ4jM/tqM=";
+    hash = "sha256-OhnAUboA/LjiB7AVqbNEVZIDSMePV1kOsMZPFB43S44=";
   };
 
   build-system = [ python3Packages.setuptools ];
 
-  postPatch = ''
-    # Update client ID for Twitch changes
-    # See: <https://github.com/TheDrHax/Twitch-Chat-Downloader/pull/16>
-    substituteInPlace tcd/example.settings.json \
-      --replace-fail jzkbprff40iqj646a697cyrvl0zt2m6 kd1unb4b3q4t58fwlpcbzcbnm76a8fp
-  '';
-
   dependencies = with python3Packages; [
     iso8601
     progressbar2
