From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunk: 0.19.0 -> 0.20.1
Date: Sat, 29 Aug 2026 18:54:13 +0000
Message-ID: <557783.patch.e443d0856870@nixpkgs.nixlore.dev>
In-Reply-To: <557783@nixpkgs.nixlore.dev>
References: <557783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557783/commits/e443d08568701c374a2661b9274781214ade5810
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 pkgs/by-name/hu/hunk/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
index 2f80eea4dd1e..aedabc1c267c 100644
--- a/pkgs/by-name/hu/hunk/package.nix
+++ b/pkgs/by-name/hu/hunk/package.nix
@@ -10,13 +10,13 @@
 
 let
   pname = "hunk";
-  version = "0.19.0";
+  version = "0.20.1";
 
   src = fetchFromGitHub {
     owner = "modem-dev";
     repo = "hunk";
     tag = "v${version}";
-    hash = "sha256-PWblqDS86PaSl5ToFawCNGTxmrWcmoBAfq8R5lMDbyk=";
+    hash = "sha256-QPo9lPxbTUfBuWEzk2YViYSaJ8/7hTC+fAnTEnI0Y20=";
   };
 
   node_modules = stdenv.mkDerivation {
@@ -56,7 +56,7 @@ let
 
     dontFixup = true;
 
-    outputHash = "sha256-Ixsv2wXb39kSRck9ZbjJjRlzn4KS2fkfl3v4MEeD7cE=";
+    outputHash = "sha256-S8YE1Er15as5Z9Rmqxf7GcvfC5B+neddSbdsxe4/2mk=";
     outputHashMode = "recursive";
   };
 in
@@ -74,7 +74,7 @@ stdenv.mkDerivation {
   # Teach `hunk skill path` to find the FHS layout under share/skills/$pname
   # (https://github.com/NixOS/nixpkgs/issues/547426) instead of $out/skills.
   postPatch = ''
-    substituteInPlace src/core/paths.ts \
+    substituteInPlace src/core/run/paths.ts \
       --replace-fail \
         'join("node_modules", "hunkdiff", skillRelativePath),' \
         'join("node_modules", "hunkdiff", skillRelativePath),
