From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dash-mpd-cli: fix build with system aws-lc, sqlite and zstd
Date: Tue, 10 Nov 2026 20:46:34 +0000
Message-ID: <586384.patch.bc319295c583@nixpkgs.nixlore.dev>
In-Reply-To: <586384@nixpkgs.nixlore.dev>
References: <586384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586384/commits/bc319295c5832db62e1eef4365dd2bc45df967b4
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dash-mpd-cli/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/da/dash-mpd-cli/package.nix b/pkgs/by-name/da/dash-mpd-cli/package.nix
index a238b86f6801..e1b9e49371df 100644
--- a/pkgs/by-name/da/dash-mpd-cli/package.nix
+++ b/pkgs/by-name/da/dash-mpd-cli/package.nix
@@ -4,6 +4,10 @@
   rustPlatform,
   fetchFromGitHub,
   makeWrapper,
+  pkg-config,
+  aws-lc,
+  sqlite,
+  zstd,
   bento4,
   protobuf,
   ffmpeg,
@@ -44,9 +48,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     makeWrapper
+    pkg-config
     protobuf
   ];
 
+  buildInputs = [
+    aws-lc
+    sqlite
+    zstd
+  ];
+
   # The tests depend on network access.
   doCheck = false;
 
