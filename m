From: "drazere" <78786391+drazere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Minor formatting fixes, had to run nix fmt
Date: Tue, 16 Jun 2026 08:25:09 +0000
Message-ID: <532231.patch.8af4211eab6e@nixpkgs.nixlore.dev>
In-Reply-To: <532231@nixpkgs.nixlore.dev>
References: <532231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532231/commits/8af4211eab6e20840dcb1811ef92cb6e075f751f
X-GitHub-Login: drazere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sunshine/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index 2e51f97bedbc..cc51f93b0f3e 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -70,14 +70,16 @@ let
     hash = "sha256-wyMZ/MKGe+/o/zria006WDeMOpwb/vkCnJlpMhw7xuw=";
   };
 
-  ffmpegPrepared = runCommand "sunshine-ffmpeg" {} ''
+  ffmpegPrepared = runCommand "sunshine-ffmpeg" { } ''
     mkdir -p $out
     tar -xzf ${ffmpegBundle} -C $out
   '';
-  gladPython = python3.withPackages (ps: with ps; [
-    jinja2
-    setuptools
-  ]);
+  gladPython = python3.withPackages (
+    ps: with ps; [
+      jinja2
+      setuptools
+    ]
+  );
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "sunshine";
