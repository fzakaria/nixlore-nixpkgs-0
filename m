From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] satysfi: fix build on darwin
Date: Mon, 01 Dec 2025 14:33:51 +0000
Message-ID: <466836.patch.100fb6fec8a4@nixpkgs.nixlore.dev>
In-Reply-To: <466836@nixpkgs.nixlore.dev>
References: <466836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466836/commits/100fb6fec8a4a76a1c5a20757bc1b1c42ce04a79
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satysfi/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/satysfi/package.nix b/pkgs/by-name/sa/satysfi/package.nix
index 3d4d042c5e88..2e7de38ddd75 100644
--- a/pkgs/by-name/sa/satysfi/package.nix
+++ b/pkgs/by-name/sa/satysfi/package.nix
@@ -4,6 +4,7 @@
   ocaml-ng,
   ipaexfont,
   junicode,
+  libpng,
   lmodern,
   lmmath,
   which,
@@ -47,7 +48,7 @@ ocamlPackages.buildDunePackage {
   };
 
   preConfigure = ''
-    substituteInPlace src/frontend/main.ml --replace \
+    substituteInPlace src/frontend/main.ml --replace-fail \
     '/usr/local/share/satysfi"; "/usr/share/satysfi' \
     $out/share/satysfi
   '';
@@ -59,6 +60,7 @@ ocamlPackages.buildDunePackage {
 
   buildInputs = [
     camlpdf
+    libpng
     yojson-with-position
   ]
   ++ (with ocamlPackages; [
