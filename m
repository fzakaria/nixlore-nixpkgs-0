From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildDartApplication: fix passAsFile
Date: Wed, 17 Jun 2026 19:36:10 +0000
Message-ID: <532760.patch.aa4e493e6f97@nixpkgs.nixlore.dev>
In-Reply-To: <532760@nixpkgs.nixlore.dev>
References: <532760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532760/commits/aa4e493e6f977b6a10475b760a4181bd07bca163
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dart/build-dart-application/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
index a1233007414c..be4924511c16 100644
--- a/pkgs/build-support/dart/build-dart-application/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/default.nix
@@ -194,7 +194,11 @@ lib.extendMkDerivation {
           builtins.attrValues pubspecLockData.dependencySources;
 
       preConfigure = args.preConfigure or "" + ''
-        ln -sf "$pubspecLockFilePath" pubspec.lock
+        if [ -z "$pubspecLockFilePath" ]; then
+          echo "$pubspecLockFile" | yq -o yaml . > pubspec.lock
+        else
+          ln -sf "$pubspecLockFilePath" pubspec.lock
+        fi
       '';
 
       # When stripping, it seems some ELF information is lost and the dart VM cli
