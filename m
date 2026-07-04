From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.botocore: use standard-format CA bundle for awscrt
Date: Sat, 04 Jul 2026 17:27:19 +0000
Message-ID: <538442.patch.33a24068654d@nixpkgs.nixlore.dev>
In-Reply-To: <538442@nixpkgs.nixlore.dev>
References: <538442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538442/commits/33a24068654d0ad1ed412cedc352d524a2ce2294
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botocore/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/botocore/default.nix b/pkgs/development/python-modules/botocore/default.nix
index 810b95dfb660..706731f2dcf4 100644
--- a/pkgs/development/python-modules/botocore/default.nix
+++ b/pkgs/development/python-modules/botocore/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
-    ln -sf ${cacert}/etc/ssl/certs/ca-bundle.crt botocore/cacert.pem
+    ln -sf ${cacert}/etc/ssl/certs/ca-no-trust-rules-bundle.crt botocore/cacert.pem
   '';
 
   build-system = [
