From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neomutt: 20250905 -> 20260501
Date: Mon, 05 Jan 2026 11:44:09 +0000
Message-ID: <477122.patch.4744d7891e4d@nixpkgs.nixlore.dev>
In-Reply-To: <477122@nixpkgs.nixlore.dev>
References: <477122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477122/commits/4744d7891e4d3481939606427a7418eb0b8dc982
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neomutt/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/neomutt/package.nix b/pkgs/by-name/ne/neomutt/package.nix
index b70f75ce00c5..3c885bf3511c 100644
--- a/pkgs/by-name/ne/neomutt/package.nix
+++ b/pkgs/by-name/ne/neomutt/package.nix
@@ -43,13 +43,13 @@ assert lib.warnIf enableMixmaster
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "neomutt";
-  version = "20250905";
+  version = "20260105";
 
   src = fetchFromGitHub {
     owner = "neomutt";
     repo = "neomutt";
     tag = finalAttrs.version;
-    hash = "sha256-RLyszU2u5jV/o6LrmZFkLx/Wu94Yq3JlXNgpe4agOZI=";
+    hash = "sha256-rdnk1wESnnoaxctkR6WvWpq+DUg86PbH9f1EtpSL5uk=";
   };
 
   buildInputs = [
@@ -87,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace auto.def --replace /usr/sbin/sendmail sendmail
-    substituteInPlace contrib/smime_keys \
+    substituteInPlace smime/smime_keys \
       --replace /usr/bin/openssl ${openssl}/bin/openssl
 
     for f in doc/*.{xml,xsl}*  ; do
@@ -125,7 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
     wrapProgram "$out/bin/neomutt" --prefix PATH : "$out/libexec/neomutt"
   ''
   + lib.optionalString enableSmimeKeys ''
-    install -m 755 $src/contrib/smime_keys $out/bin;
+    install -m 755 $src/smime/smime_keys $out/bin;
     substituteInPlace $out/bin/smime_keys \
       --replace-fail '/usr/bin/openssl' '${openssl}/bin/openssl';
   ''
