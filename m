From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/47] python3Packages.bork: remove superfluous pythonOlder
Date: Mon, 19 Jan 2026 15:53:12 +0000
Message-ID: <481668.patch.8a0096477ebb@nixpkgs.nixlore.dev>
In-Reply-To: <481668@nixpkgs.nixlore.dev>
References: <481668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481668/commits/8a0096477ebbef3863d26c97e079e3d97de5beb4
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bork/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bork/default.nix b/pkgs/development/python-modules/bork/default.nix
index bbc47f0f3a89..a56dd1481871 100644
--- a/pkgs/development/python-modules/bork/default.nix
+++ b/pkgs/development/python-modules/bork/default.nix
@@ -9,7 +9,6 @@
   setuptools,
   build,
   coloredlogs,
-  importlib-metadata,
   packaging,
   pip,
   toml,
@@ -45,8 +44,7 @@ buildPythonPackage rec {
     pip
     urllib3
   ]
-  ++ lib.optionals (pythonOlder "3.11") [ toml ]
-  ++ lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
+  ++ lib.optionals (pythonOlder "3.11") [ toml ];
 
   pythonImportsCheck = [
     "bork"
