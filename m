From: "Flaviu Tamas" <me@flaviutamas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycurl: fix cross compilation
Date: Sat, 10 Oct 2026 23:19:31 +0000
Message-ID: <572633.patch.b5a22af58845@nixpkgs.nixlore.dev>
In-Reply-To: <572633@nixpkgs.nixlore.dev>
References: <572633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572633/commits/b5a22af5884591a171f6e79ce8b8c948acd66392
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the host curl-config shell script to obtain the include and library paths for pycurl. The native curl-config instead selects build-platform libraries and causes cross linking to fail with an incompatible libcurl.

Assisted-by: Codex (GPT-6)
---
 pkgs/development/python-modules/pycurl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pycurl/default.nix b/pkgs/development/python-modules/pycurl/default.nix
index 522d5da807f2..dd4fd7916644 100644
--- a/pkgs/development/python-modules/pycurl/default.nix
+++ b/pkgs/development/python-modules/pycurl/default.nix
@@ -46,7 +46,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  nativeBuildInputs = [ curl ];
+  env.PYCURL_CURL_CONFIG = "${curl.dev}/bin/curl-config";
 
   buildInputs = [
     curl
