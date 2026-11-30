From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-aitum-multistream: 1.0.7 -> 1.0.10
Date: Mon, 30 Nov 2026 02:33:34 +0000
Message-ID: <595333.patch.872b3e1b8480@nixpkgs.nixlore.dev>
In-Reply-To: <595333@nixpkgs.nixlore.dev>
References: <595333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595333/commits/872b3e1b84801c93d59f6d19a7bf8694662e8e77
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../obs-studio/plugins/obs-aitum-multistream.diff  | 14 --------------
 .../obs-studio/plugins/obs-aitum-multistream.nix   | 13 ++-----------
 2 files changed, 2 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.diff

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.diff b/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.diff
deleted file mode 100644
index e4d846b6991c..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.diff
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --color -urpN obs-aitum-multistream.bak/file-updater.c obs-aitum-multistream/file-updater.c
---- obs-aitum-multistream.bak/file-updater.c	2025-07-18 17:41:35.605779462 -0400
-+++ obs-aitum-multistream/file-updater.c	2025-07-18 17:45:29.485046420 -0400
-@@ -83,8 +83,8 @@ static bool do_http_request(struct updat
- 	curl_easy_setopt(info->curl, CURLOPT_ERRORBUFFER, info->error);
- 	curl_easy_setopt(info->curl, CURLOPT_WRITEFUNCTION, http_write);
- 	curl_easy_setopt(info->curl, CURLOPT_WRITEDATA, info);
--	curl_easy_setopt(info->curl, CURLOPT_FAILONERROR, true);
--	curl_easy_setopt(info->curl, CURLOPT_NOSIGNAL, 1);
-+	curl_easy_setopt(info->curl, CURLOPT_FAILONERROR, 1L);
-+	curl_easy_setopt(info->curl, CURLOPT_NOSIGNAL, 1L);
- 	curl_easy_setopt(info->curl, CURLOPT_ACCEPT_ENCODING, "");
- 	curl_obs_set_revoke_setting(info->curl);
- 
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.nix b/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.nix
index a8e289c5cf0c..4536076e01bb 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.nix
@@ -10,24 +10,15 @@
 
 stdenv.mkDerivation rec {
   pname = "obs-aitum-multistream";
-  version = "1.0.7";
+  version = "1.0.10";
 
   src = fetchFromGitHub {
     owner = "Aitum";
     repo = "obs-aitum-multistream";
     tag = version;
-    hash = "sha256-TqddyTBRWLyfwYi9I0nQE8Z19YL2RwkZqUwi7F9XpwQ=";
+    hash = "sha256-XCJNjfHn2q1GSFi/7ENwuNvwvRPNh0lU2O2v2fbuiDs=";
   };
 
-  # Remove after https://github.com/Aitum/obs-aitum-multistream/pull/15 is released :)
-  patches = [ ./obs-aitum-multistream.diff ];
-
-  # Fix FTBFS with Qt >= 6.8
-  prePatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail 'find_qt(COMPONENTS Widgets Core)' 'find_package(Qt6 REQUIRED COMPONENTS Core Widgets)'
-  '';
-
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     curl
