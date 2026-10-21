From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] music-assistant: fix sporadic test failure
Date: Wed, 21 Oct 2026 20:41:09 +0000
Message-ID: <576995.patch.b4a53e2c89e9@nixpkgs.nixlore.dev>
In-Reply-To: <576995@nixpkgs.nixlore.dev>
References: <576995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576995/commits/b4a53e2c89e97c18e7750548f50811883c4b5db9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 3536600c9199..e281f4d1ed75 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -4,6 +4,7 @@
   airplay-cli,
   python3Packages,
   fetchFromGitHub,
+  fetchpatch,
   ffmpeg_7-headless,
   nixosTests,
   openssl,
@@ -90,6 +91,13 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   };
 
   patches = [
+    # Fix streams tests leaking a raised log level into other tests
+    # https://github.com/music-assistant/server/pull/6344
+    (fetchpatch {
+      url = "https://github.com/music-assistant/server/commit/28a25af1674cb9a72cc9f6a9fb8faf6632857222.patch";
+      hash = "sha256-sOF1RTt8+DJ10+pMYFuwgdq00FQ9XVWSYfX8qexYP48=";
+    })
+
     (replaceVars ./ffmpeg.patch {
       ffmpeg = lib.getExe' ffmpeg_7-headless "ffmpeg";
       ffprobe = lib.getExe' ffmpeg_7-headless "ffprobe";
