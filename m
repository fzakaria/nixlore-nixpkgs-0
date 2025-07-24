From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] electron-cash: fix secp256k1 lib name change
Date: Thu, 24 Jul 2025 08:48:05 +0000
Message-ID: <427999.patch.a46557cbd381@nixpkgs.nixlore.dev>
In-Reply-To: <427999@nixpkgs.nixlore.dev>
References: <427999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427999/commits/a46557cbd381ded0767bd8aa5b10a27f3c0100e4
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/electron-cash/package.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/el/electron-cash/package.nix b/pkgs/by-name/el/electron-cash/package.nix
index b8c8b6b05fb7..876706d6168c 100644
--- a/pkgs/by-name/el/electron-cash/package.nix
+++ b/pkgs/by-name/el/electron-cash/package.nix
@@ -76,14 +76,19 @@ python3Packages.buildPythonApplication rec {
   # 2. The code should be compatible with python-dateutil 2.10 which is the
   # version we have in nixpkgs. Changelog:
   # <https://dateutil.readthedocs.io/en/latest/changelog.html#version-2-9-0-post0-2024-03-01>
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "(share_dir" '("share"'
-    substituteInPlace electroncash/secp256k1.py \
-      --replace-fail "libsecp256k1.so.0" "${secp256k1}/lib/libsecp256k1.so.5"
-    substituteInPlace contrib/requirements/requirements.txt \
-      --replace-fail "python-dateutil<2.9" "python-dateutil<2.10"
-  '';
+  postPatch =
+    let
+      libsecp256k1_name =
+        if stdenv.hostPlatform.isDarwin then "libsecp256k1.0.dylib" else "libsecp256k1.so.0";
+    in
+    ''
+      substituteInPlace setup.py \
+        --replace-fail "(share_dir" '("share"'
+      substituteInPlace electroncash/secp256k1.py \
+        --replace-fail "${libsecp256k1_name}" "${secp256k1}/lib/libsecp256k1${stdenv.hostPlatform.extensions.sharedLibrary}"
+      substituteInPlace contrib/requirements/requirements.txt \
+        --replace-fail "python-dateutil<2.9" "python-dateutil<2.10"
+    '';
 
   preFixup = ''
     makeWrapperArgs+=("''${qtWrapperArgs[@]}")
