From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/47] python3Packages.wandb: remove superfluous pythonOlder
Date: Mon, 19 Jan 2026 15:53:49 +0000
Message-ID: <481668.patch.05a0a0bd06ca@nixpkgs.nixlore.dev>
In-Reply-To: <481668@nixpkgs.nixlore.dev>
References: <481668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481668/commits/05a0a0bd06ca37f8af149310dcde00400b96a073
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wandb/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index 0cf349f2f859..e7b2ef517b11 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -32,7 +32,6 @@
   setproctitle,
   setuptools,
   pythonOlder,
-  eval-type-backport,
   typing-extensions,
 
   # tests
@@ -207,9 +206,6 @@ buildPythonPackage rec {
     # setuptools is necessary since pkg_resources is required at runtime.
     setuptools
   ]
-  ++ lib.optionals (pythonOlder "3.10") [
-    eval-type-backport
-  ]
   ++ lib.optionals (pythonOlder "3.12") [
     typing-extensions
   ];
