From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/43] python3Packages.snscrape: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:28:19 +0000
Message-ID: <481332.patch.30d6e9d4116a@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/30d6e9d4116a0756d328182ce21a001a58d514cf
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/snscrape/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/snscrape/default.nix b/pkgs/development/python-modules/snscrape/default.nix
index b0640323c5ed..5c8ea1fb30fb 100644
--- a/pkgs/development/python-modules/snscrape/default.nix
+++ b/pkgs/development/python-modules/snscrape/default.nix
@@ -6,8 +6,6 @@
   fetchpatch,
   filelock,
   lxml,
-  pythonOlder,
-  pytz,
   requests,
   setuptools-scm,
 }:
@@ -41,8 +39,7 @@ buildPythonPackage rec {
     lxml
     requests
   ]
-  ++ requests.optional-dependencies.socks
-  ++ lib.optionals (pythonOlder "3.9") [ pytz ];
+  ++ requests.optional-dependencies.socks;
 
   # There are no tests; make sure the executable works.
   checkPhase = ''
