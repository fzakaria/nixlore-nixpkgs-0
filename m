From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dos2unix: moderniuze, split outputs, change changelog link
Date: Thu, 04 Jun 2026 19:23:32 +0000
Message-ID: <528086.patch.0d5e7c216670@nixpkgs.nixlore.dev>
In-Reply-To: <528086@nixpkgs.nixlore.dev>
References: <528086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528086/commits/0d5e7c216670c8808a4a63da847233ba6beb55eb
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dos2unix/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dos2unix/package.nix b/pkgs/by-name/do/dos2unix/package.nix
index 99f0fd393238..67263e3061bb 100644
--- a/pkgs/by-name/do/dos2unix/package.nix
+++ b/pkgs/by-name/do/dos2unix/package.nix
@@ -15,16 +15,26 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-dfaSuEhMjCRXmi/9h98WuclCjtlUl+M5OiHRugaXrDM=";
   };
 
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+
   nativeBuildInputs = [
     perl
     gettext
   ];
   makeFlags = [ "prefix=${placeholder "out"}" ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
+
   meta = {
     description = "Convert text files with DOS or Mac line breaks to Unix line breaks and vice versa";
     homepage = "https://waterlan.home.xs4all.nl/dos2unix.html";
-    changelog = "https://sourceforge.net/p/dos2unix/dos2unix/ci/dos2unix-${finalAttrs.version}/tree/dos2unix/NEWS.txt?format=raw";
+    changelog = "https://waterlan.home.xs4all.nl/dos2unix/ChangeLog.txt";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [
       sandarukasa
