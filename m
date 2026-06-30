From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopidy-youtube: 3.7 -> 4.0
Date: Tue, 30 Jun 2026 17:33:50 +0000
Message-ID: <537133.patch.cd091ed09963@nixpkgs.nixlore.dev>
In-Reply-To: <537133@nixpkgs.nixlore.dev>
References: <537133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537133/commits/cd091ed099635ea93b6064ac57d092b9a9aeb3eb
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi coding agent / Mika (OpenAI GPT-5.5)
---
 pkgs/applications/audio/mopidy/youtube.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/youtube.nix b/pkgs/applications/audio/mopidy/youtube.nix
index dc9aaaaaae7a..3316266fc786 100644
--- a/pkgs/applications/audio/mopidy/youtube.nix
+++ b/pkgs/applications/audio/mopidy/youtube.nix
@@ -9,14 +9,14 @@
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mopidy-youtube";
-  version = "3.7";
+  version = "4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "natumbri";
     repo = "mopidy-youtube";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iFt7r8Ljymc+grNJiOClTHkZOeo7AcYpcNc8tLMPROk=";
+    hash = "sha256-zNK44Nh60jQKsMlgofU8UJp8DkswusLKjNUFSWRdKME=";
   };
 
   postPatch = ''
@@ -27,6 +27,8 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       --replace-fail 'patcher = mock.patch.object(youtube, "youtube_dl", spec=youtube_dl)' \
       'patcher = mock.patch.object(youtube, "youtube_dl", spec=yt_dlp)' \
       --replace-fail '"youtube_dl_package": "youtube_dl",' '"youtube_dl_package": "yt_dlp",'
+    substituteInPlace tests/test_extension.py \
+      --replace-fail 'assert "musicapi_cookie" in schema' 'assert "musicapi_cookiefile" in schema'
   '';
 
   build-system = [
