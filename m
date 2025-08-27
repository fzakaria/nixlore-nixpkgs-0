From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ffmpeg: switch to new source repo
Date: Wed, 27 Aug 2025 17:34:48 +0000
Message-ID: <437595.patch.9192040894ca@nixpkgs.nixlore.dev>
In-Reply-To: <437595@nixpkgs.nixlore.dev>
References: <437595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437595/commits/9192040894caa87e0c6a4a0fce758d86cb72150f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 9797f53c9284..d9bfa295972a 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -15,9 +15,11 @@
   # NOTICE: Always use this argument to override the version. Do not use overrideAttrs.
   version, # ffmpeg ABI version. Also declare this if you're overriding the source.
   hash ? "", # hash of the upstream source for the given ABI version
-  source ? fetchgit {
-    url = "https://git.ffmpeg.org/ffmpeg.git";
-    rev = "n${version}";
+  source ? fetchFromGitea {
+    domain = "code.ffmpeg.org";
+    owner = "FFmpeg";
+    repo = "FFmpeg";
+    tag = "n${version}";
     inherit hash;
   },
 
@@ -40,7 +42,7 @@
   # instead.
   withFullDeps ? ffmpegVariant == "full",
 
-  fetchgit,
+  fetchFromGitea,
   fetchpatch2,
 
   # Feature flags
