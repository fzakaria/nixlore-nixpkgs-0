From: "utopiatopia" <98685984+utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-editor: 29.6.2 -> 29.7.0
Date: Mon, 19 Jan 2026 03:04:58 +0000
Message-ID: <481509.patch.c4d9bf4d27cc@nixpkgs.nixlore.dev>
In-Reply-To: <481509@nixpkgs.nixlore.dev>
References: <481509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481509/commits/c4d9bf4d27cc6c0efc4468489a35cc04e5d13f50
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/auto-editor/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/au/auto-editor/package.nix b/pkgs/by-name/au/auto-editor/package.nix
index 3824c3a00534..045a066e1910 100644
--- a/pkgs/by-name/au/auto-editor/package.nix
+++ b/pkgs/by-name/au/auto-editor/package.nix
@@ -10,6 +10,7 @@
   withVpx ? true,
   withSvtAv1 ? true,
   withCuda ? false,
+  withVpl ? stdenv.hostPlatform.isLinux,
 
   ffmpeg-full,
   yt-dlp,
@@ -29,13 +30,13 @@
 
 buildNimPackage rec {
   pname = "auto-editor";
-  version = "29.6.1";
+  version = "29.7.0";
 
   src = fetchFromGitHub {
     owner = "WyattBlue";
     repo = "auto-editor";
     tag = version;
-    hash = "sha256-7/ey7nZdy1SnGdW5LjX7dtxyqqvrTuIvtJXMXYVYB6k=";
+    hash = "sha256-R1GnvFjC/nq/gIiX6rUxP7qR3IfpGfc4Ci28AIk4CfQ=";
   };
 
   lockFile = ./lock.json;
@@ -51,14 +52,15 @@ buildNimPackage rec {
   ++ lib.optionals withWhisper [ whisper-cpp ]
   ++ lib.optionals withVpx [ libvpx ]
   ++ lib.optionals withSvtAv1 [ svt-av1 ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ libvpl ];
+  ++ lib.optionals withVpl [ libvpl ];
 
   nimFlags =
     lib.optionals withHEVC [ "-d:enable_hevc" ]
     ++ lib.optionals withWhisper [ "-d:enable_whisper" ]
     ++ lib.optionals withVpx [ "-d:enable_vpx" ]
     ++ lib.optionals withSvtAv1 [ "-d:enable_svtav1" ]
-    ++ lib.optionals withCuda [ "-d:enable_cuda" ];
+    ++ lib.optionals withCuda [ "-d:enable_cuda" ]
+    ++ lib.optionals withVpl [ "-d:enable_vpl" ];
 
   postPatch = ''
     substituteInPlace src/log.nim \
