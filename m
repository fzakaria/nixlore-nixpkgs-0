From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.curl-cffi: remove workaround
Date: Thu, 20 Aug 2026 04:45:20 +0000
Message-ID: <554592.patch.d8cc4662f1aa@nixpkgs.nixlore.dev>
In-Reply-To: <554592@nixpkgs.nixlore.dev>
References: <554592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554592/commits/d8cc4662f1aa9cecd143052250d6cd7cb4c0aa55
X-GitHub-Login: eztakesin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/curl-cffi/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
index a7cb72c848d9..d46265dd2449 100644
--- a/pkgs/development/python-modules/curl-cffi/default.nix
+++ b/pkgs/development/python-modules/curl-cffi/default.nix
@@ -52,11 +52,6 @@ buildPythonPackage rec {
     rich
   ];
 
-  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    install_name_tool -add_rpath "${curl-impersonate}/lib" \
-      $out/${python.sitePackages}/curl_cffi/_wrapper.abi3.so
-  '';
-
   pythonImportsCheck = [ "curl_cffi" ];
 
   nativeCheckInputs = [
