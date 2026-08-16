From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildDartApplication: rm passAsFile
Date: Sun, 16 Aug 2026 14:07:50 +0000
Message-ID: <553331.patch.c3e2dd6a2e83@nixpkgs.nixlore.dev>
In-Reply-To: <553331@nixpkgs.nixlore.dev>
References: <553331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553331/commits/c3e2dd6a2e839b5a7c8ecdec172cad83f2fb0818
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dart/build-dart-application/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
index a1233007414c..a58100431d98 100644
--- a/pkgs/build-support/dart/build-dart-application/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/default.nix
@@ -201,7 +201,10 @@ lib.extendMkDerivation {
       # runs instead of the expected program. Don't strip if it's an exe output.
       dontStrip = args.dontStrip or (dartOutputType == "exe");
 
-      passAsFile = [ "pubspecLockFile" ];
+      env = {
+        pubspecLockFilePath = writeText "pubspec.lock" pubspecLockFile;
+      }
+      // (args.env or { });
 
       passthru = {
         pubspecLock = pubspecLockData;
