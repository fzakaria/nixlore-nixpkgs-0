From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/65] python3Packages.mailmanclient: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:49 +0000
Message-ID: <481065.patch.1cc43bf10a0f@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/1cc43bf10a0f681c3e9d60f9be632327fdd654ca
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mailmanclient/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mailmanclient/default.nix b/pkgs/development/python-modules/mailmanclient/default.nix
index b15cd1ab25e7..b00661f89d09 100644
--- a/pkgs/development/python-modules/mailmanclient/default.nix
+++ b/pkgs/development/python-modules/mailmanclient/default.nix
@@ -2,9 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
   requests,
-  typing-extensions,
 }:
 
 buildPythonPackage rec {
@@ -17,7 +15,7 @@ buildPythonPackage rec {
     hash = "sha256-Y1gcYEyn6sAhSJwVqsygaklY63b2ZXTG+rBerGVN2Fc=";
   };
 
-  propagatedBuildInputs = [ requests ] ++ lib.optionals (pythonOlder "3.8") [ typing-extensions ];
+  propagatedBuildInputs = [ requests ];
 
   # Tests require a running Mailman instance
   doCheck = false;
