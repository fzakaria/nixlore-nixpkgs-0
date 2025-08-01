From: "Ayan Banerjee" <ayanbanrj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sv-lang: 7.0 -> 9.0
Date: Fri, 01 Aug 2025 13:09:49 +0000
Message-ID: <430115.patch.55d6a6e2b230@nixpkgs.nixlore.dev>
In-Reply-To: <430115@nixpkgs.nixlore.dev>
References: <430115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430115/commits/55d6a6e2b2305fb4de61cc9d08de080aa3d6b40d
X-GitHub-Login: ayanbanrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/sv-lang/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sv/sv-lang/package.nix b/pkgs/by-name/sv/sv-lang/package.nix
index 65e51db70263..8383a80c3b05 100644
--- a/pkgs/by-name/sv/sv-lang/package.nix
+++ b/pkgs/by-name/sv/sv-lang/package.nix
@@ -13,18 +13,19 @@
 
 stdenv.mkDerivation rec {
   pname = "sv-lang";
-  version = "7.0";
+  version = "9.0";
 
   src = fetchFromGitHub {
     owner = "MikePopoloski";
     repo = "slang";
     rev = "v${version}";
-    sha256 = "sha256-msSc6jw2xbEZfOwtqwFEDIKcwf5SDKp+j15lVbNO98g=";
+    sha256 = "sha256-U/ApMo07+WwNjGcHP/lyT0htA693gSsTdxJLlTLUVAU=";
   };
 
   postPatch = ''
     substituteInPlace external/CMakeLists.txt \
-      --replace-fail 'set(mimalloc_min_version "2.1")' 'set(mimalloc_min_version "${lib.versions.majorMinor mimalloc.version}")'
+      --replace-fail 'set(mimalloc_min_version "2.2")' 'set(mimalloc_min_version "${lib.versions.majorMinor mimalloc.version}")' \
+      --replace-fail 'set(fmt_min_version "11.2")' 'set(mimalloc_min_version "${lib.versions.majorMinor fmt_11.version}")'
   '';
 
   cmakeFlags = [
