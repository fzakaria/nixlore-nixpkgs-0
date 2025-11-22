From: "ash" <x-hv2j5m@keysmash.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unicode-paracode: use unicode-character-database for UnicodeData.txt
Date: Sat, 22 Nov 2025 11:03:11 +0000
Message-ID: <463967.patch.d0412c717a9b@nixpkgs.nixlore.dev>
In-Reply-To: <463967@nixpkgs.nixlore.dev>
References: <463967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463967/commits/d0412c717a9b2be8d4647f2f9b19862b224a6fa5
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unicode-paracode/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/un/unicode-paracode/package.nix b/pkgs/by-name/un/unicode-paracode/package.nix
index 8a3d7028f74b..48257caf76bc 100644
--- a/pkgs/by-name/un/unicode-paracode/package.nix
+++ b/pkgs/by-name/un/unicode-paracode/package.nix
@@ -5,6 +5,7 @@
   python3Packages,
   installShellFiles,
   gitUpdater,
+  unicode-character-database,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -27,18 +28,13 @@ python3Packages.buildPythonApplication rec {
     })
   ];
 
-  ucdtxt = fetchurl {
-    url = "https://www.unicode.org/Public/16.0.0/ucd/UnicodeData.txt";
-    sha256 = "sha256-/1jlgjvQlRZlZKAG5H0RETCBPc+L8jTvefpRqHDttI8=";
-  };
-
   nativeBuildInputs = [ installShellFiles ];
 
   build-system = with python3Packages; [ setuptools ];
 
   postFixup = ''
     substituteInPlace "$out/bin/.unicode-wrapped" \
-      --replace-fail "/usr/share/unicode/UnicodeData.txt" "$ucdtxt"
+      --replace-fail "/usr/share/unicode/UnicodeData.txt" "${unicode-character-database}/share/unicode/UnicodeData.txt"
   '';
 
   postInstall = ''
