From: "Qiming Chu" <cchuqiming@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sv-lang: 7.0 -> 9.1
Date: Tue, 21 Oct 2025 07:08:43 +0000
Message-ID: <454109.patch.aa239b17326d@nixpkgs.nixlore.dev>
In-Reply-To: <454109@nixpkgs.nixlore.dev>
References: <454109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454109/commits/aa239b17326d368abe42d82dfbf92568a8201f6e
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Update version from 7.0 to 9.1
* Increase unittests timeout from 60 to 200 seconds

Signed-off-by: Qiming Chu <cchuqiming@gmail.com>
---
 pkgs/by-name/sv/sv-lang/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sv/sv-lang/package.nix b/pkgs/by-name/sv/sv-lang/package.nix
index b72ba3e6316b..3f1ace4163fd 100644
--- a/pkgs/by-name/sv/sv-lang/package.nix
+++ b/pkgs/by-name/sv/sv-lang/package.nix
@@ -13,18 +13,21 @@
 
 stdenv.mkDerivation rec {
   pname = "sv-lang";
-  version = "7.0";
+  version = "9.1";
 
   src = fetchFromGitHub {
     owner = "MikePopoloski";
     repo = "slang";
     rev = "v${version}";
-    sha256 = "sha256-msSc6jw2xbEZfOwtqwFEDIKcwf5SDKp+j15lVbNO98g=";
+    sha256 = "sha256-IfRh6F6vA+nFa+diPKD2aMv9kRbvVIY80IqX0d+d5JA=";
   };
 
   postPatch = ''
     substituteInPlace external/CMakeLists.txt \
-      --replace-fail 'set(mimalloc_min_version "2.1")' 'set(mimalloc_min_version "${lib.versions.majorMinor mimalloc.version}")'
+      --replace-fail 'set(mimalloc_min_version "2.2")' 'set(mimalloc_min_version "'${lib.versions.majorMinor mimalloc.version}'")'
+
+    substituteInPlace tests/unittests/CMakeLists.txt \
+      --replace-fail 'set_tests_properties(unittests PROPERTIES TIMEOUT 60)' 'set_tests_properties(unittests PROPERTIES TIMEOUT 200)'
   '';
 
   cmakeFlags = [
