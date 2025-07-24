From: "Paul TREHIOU" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] electron-cash: do not set hard limit on dateutil version
Date: Thu, 24 Jul 2025 08:48:06 +0000
Message-ID: <427999.patch.25a7503305fc@nixpkgs.nixlore.dev>
In-Reply-To: <427999@nixpkgs.nixlore.dev>
References: <427999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427999/commits/25a7503305fcf13ff1e1dc2281137592ae563c9f
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/el/electron-cash/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/electron-cash/package.nix b/pkgs/by-name/el/electron-cash/package.nix
index 876706d6168c..6c4eb1759b61 100644
--- a/pkgs/by-name/el/electron-cash/package.nix
+++ b/pkgs/by-name/el/electron-cash/package.nix
@@ -87,7 +87,7 @@ python3Packages.buildPythonApplication rec {
       substituteInPlace electroncash/secp256k1.py \
         --replace-fail "${libsecp256k1_name}" "${secp256k1}/lib/libsecp256k1${stdenv.hostPlatform.extensions.sharedLibrary}"
       substituteInPlace contrib/requirements/requirements.txt \
-        --replace-fail "python-dateutil<2.9" "python-dateutil<2.10"
+        --replace-fail "python-dateutil<2.9" "python-dateutil"
     '';
 
   preFixup = ''
