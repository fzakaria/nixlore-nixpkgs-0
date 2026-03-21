From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cryptomator: move SOURCE_DATE_EPOCH into env for structuredAttrs
Date: Sat, 21 Mar 2026 23:32:16 +0000
Message-ID: <502063.patch.fb059853b250@nixpkgs.nixlore.dev>
In-Reply-To: <502063@nixpkgs.nixlore.dev>
References: <502063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502063/commits/fb059853b25057c037ff41e9f15b1eef660b0f91
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cryptomator/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/cryptomator/package.nix b/pkgs/by-name/cr/cryptomator/package.nix
index e374518ca5cc..223b1e83adb1 100644
--- a/pkgs/by-name/cr/cryptomator/package.nix
+++ b/pkgs/by-name/cr/cryptomator/package.nix
@@ -35,12 +35,11 @@ maven.buildMavenPackage rec {
   mvnParameters = "-Dmaven.test.skip=true -Plinux";
   mvnHash = "sha256-IVOcDFW5YKgUHJKX3ZXYVnOevwmOwN5yEU8jfPtCY1I=";
   mvnFetchExtraArgs.env = {
-    inherit SOURCE_DATE_EPOCH;
+    inherit (env) SOURCE_DATE_EPOCH;
   };
 
   # fix for "date 1980-01-01T00:00:00Z is not within the valid range 1980-01-01T00:00:02Z to 2099-12-31T23:59:59Z"
-  # this should be in env, but looks like buildMavenPackage doesn't support that
-  SOURCE_DATE_EPOCH = 315532802; # 1980-01-01T00:00:02Z
+  env.SOURCE_DATE_EPOCH = 315532802; # 1980-01-01T00:00:02Z
 
   preBuild = ''
     VERSION=${version}
