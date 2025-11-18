From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg-normalize: 1.31.3 -> 1.36.0
Date: Tue, 18 Nov 2025 09:11:18 +0000
Message-ID: <462832.patch.00557ada7d4e@nixpkgs.nixlore.dev>
In-Reply-To: <462832@nixpkgs.nixlore.dev>
References: <462832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462832/commits/00557ada7d4e9a54a0b0f01e5d231cded8492995
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffmpeg-normalize/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ff/ffmpeg-normalize/package.nix b/pkgs/by-name/ff/ffmpeg-normalize/package.nix
index 4739db508f91..1001e7173d9d 100644
--- a/pkgs/by-name/ff/ffmpeg-normalize/package.nix
+++ b/pkgs/by-name/ff/ffmpeg-normalize/package.nix
@@ -7,27 +7,36 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "ffmpeg-normalize";
-  version = "1.31.3";
+  version = "1.36.0";
   format = "pyproject";
 
   src = fetchPypi {
     inherit version;
     pname = "ffmpeg_normalize";
-    hash = "sha256-sewDSBUX6gCZSIHeRtpx5fQGtOKN8OWZKrtCF2bgI9Y=";
+    hash = "sha256-85gfTGHLsLteHdVdy/NBFzta7JJfjeCFBgelHOKgNH8=";
   };
 
-  build-system = with python3Packages; [
-    setuptools
-  ];
+  build-system = with python3Packages; [ uv-build ];
 
   dependencies =
     with python3Packages;
     [
       colorlog
       ffmpeg-progress-yield
+      mutagen
     ]
     ++ [ ffmpeg ];
 
+  postPatch = with python3Packages; ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+      'requires = ["uv_build>=0.8.14,<0.9.0"]' \
+      'requires = ["uv_build==${uv-build.version}"]' \
+      --replace-fail \
+      'colorlog==6.7.0' \
+      'colorlog==${colorlog.version}'
+  '';
+
   checkPhase = ''
     runHook preCheck
 
