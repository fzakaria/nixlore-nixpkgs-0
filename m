From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/39] piliplus: make extraWrapProgramArgs a list
Date: Sun, 13 Sep 2026 16:10:41 +0000
Message-ID: <562933.patch.cfd4f38e130c@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/cfd4f38e130c74f84999456e4db366d5c1c39d39
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piliplus/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
index 3c40dea48cbf..dbd55ca788dc 100644
--- a/pkgs/by-name/pi/piliplus/package.nix
+++ b/pkgs/by-name/pi/piliplus/package.nix
@@ -119,7 +119,12 @@ flutter.buildFlutterApplication {
 
   flutterBuildFlags = [ "--dart-define-from-file=pili_release.json" ];
 
-  extraWrapProgramArgs = "--prefix LD_LIBRARY_PATH : $out/app/piliplus/lib";
+  extraWrapProgramArgs = [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "$out/app/piliplus/lib"
+  ];
 
   postInstall = ''
     declare -A sizes=(
