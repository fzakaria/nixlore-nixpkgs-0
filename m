From: "Jon Hermansen" <jon@jh86.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-aitum-multistream: fix build
Date: Fri, 18 Jul 2025 22:20:49 +0000
Message-ID: <426507.patch.34eec3a4bde9@nixpkgs.nixlore.dev>
In-Reply-To: <426507@nixpkgs.nixlore.dev>
References: <426507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426507/commits/34eec3a4bde9c2f8a56f107f1f433b44b5d61d9f
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-studio/plugins/obs-aitum-multistream.diff  | 14 ++++++++++++++
 .../obs-studio/plugins/obs-aitum-multistream.nix   |  3 +++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.diff

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.diff b/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.diff
new file mode 100644
index 000000000000..e4d846b6991c
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.diff
@@ -0,0 +1,14 @@
+diff --color -urpN obs-aitum-multistream.bak/file-updater.c obs-aitum-multistream/file-updater.c
+--- obs-aitum-multistream.bak/file-updater.c	2025-07-18 17:41:35.605779462 -0400
++++ obs-aitum-multistream/file-updater.c	2025-07-18 17:45:29.485046420 -0400
+@@ -83,8 +83,8 @@ static bool do_http_request(struct updat
+ 	curl_easy_setopt(info->curl, CURLOPT_ERRORBUFFER, info->error);
+ 	curl_easy_setopt(info->curl, CURLOPT_WRITEFUNCTION, http_write);
+ 	curl_easy_setopt(info->curl, CURLOPT_WRITEDATA, info);
+-	curl_easy_setopt(info->curl, CURLOPT_FAILONERROR, true);
+-	curl_easy_setopt(info->curl, CURLOPT_NOSIGNAL, 1);
++	curl_easy_setopt(info->curl, CURLOPT_FAILONERROR, 1L);
++	curl_easy_setopt(info->curl, CURLOPT_NOSIGNAL, 1L);
+ 	curl_easy_setopt(info->curl, CURLOPT_ACCEPT_ENCODING, "");
+ 	curl_obs_set_revoke_setting(info->curl);
+ 
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.nix b/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.nix
index c97b47e98266..5d8964588971 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.nix
@@ -19,6 +19,9 @@ stdenv.mkDerivation rec {
     hash = "sha256-TqddyTBRWLyfwYi9I0nQE8Z19YL2RwkZqUwi7F9XpwQ=";
   };
 
+  # Remove after https://github.com/Aitum/obs-aitum-multistream/pull/15 is released :)
+  patches = [ ./obs-aitum-multistream.diff ];
+
   # Fix FTBFS with Qt >= 6.8
   prePatch = ''
     substituteInPlace CMakeLists.txt \
