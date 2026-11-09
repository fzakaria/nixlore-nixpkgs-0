From: "Issai H" <git@issai.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.yt-dlp-dearrow: fix build
Date: Mon, 09 Nov 2026 08:02:28 +0000
Message-ID: <585307.patch.d48ba16f92a4@nixpkgs.nixlore.dev>
In-Reply-To: <585307@nixpkgs.nixlore.dev>
References: <585307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585307/commits/d48ba16f92a42cdc721fb8008810324e0bd55ed2
X-GitHub-Login: TheLimifiedLime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yt-dlp-dearrow/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/yt-dlp-dearrow/default.nix b/pkgs/development/python-modules/yt-dlp-dearrow/default.nix
index ae182ce79a47..6e1ed22d6e7f 100644
--- a/pkgs/development/python-modules/yt-dlp-dearrow/default.nix
+++ b/pkgs/development/python-modules/yt-dlp-dearrow/default.nix
@@ -23,6 +23,9 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "yt_dlp_plugins" ];
 
+  # setup.cfg declares name as only "DeArrow"
+  dontCheckPythonMetadata = true;
+
   meta = {
     description = "Post-processor plugin to use DeArrow video titles in YT-DLP";
     homepage = "https://github.com/QuantumWarpCode/yt-dlp-dearrow";
