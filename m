From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycurl: fix cross
Date: Sun, 19 Apr 2026 17:08:32 +0000
Message-ID: <511498.patch.4d90cf200119@nixpkgs.nixlore.dev>
In-Reply-To: <511498@nixpkgs.nixlore.dev>
References: <511498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511498/commits/4d90cf20011951ff51897b01d068605b8f1e67f8
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycurl/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycurl/default.nix b/pkgs/development/python-modules/pycurl/default.nix
index 49be840bf8f9..8e8511a32a8c 100644
--- a/pkgs/development/python-modules/pycurl/default.nix
+++ b/pkgs/development/python-modules/pycurl/default.nix
@@ -51,13 +51,16 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  nativeBuildInputs = [ curl ];
-
   buildInputs = [
     curl
     openssl
   ];
 
+  # Make it so only curl-config is provided, without accidentally providing
+  # the wrong .so files when cross compiling, which is what happens if you use
+  # nativeBuildInputs instead.
+  env.PYCURL_CURL_CONFIG = "${lib.getExe' (lib.getDev curl) "curl-config"}";
+
   pythonImportsCheck = [ "pycurl" ];
 
   nativeCheckInputs = [
