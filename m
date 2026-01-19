From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/47] python3Packages.ansible-runner: remove superfluous pythonOlder
Date: Mon, 19 Jan 2026 15:53:10 +0000
Message-ID: <481668.patch.9daf3201666d@nixpkgs.nixlore.dev>
In-Reply-To: <481668@nixpkgs.nixlore.dev>
References: <481668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481668/commits/9daf3201666d4ccdb353657c9acffc9bc8121f98
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible-runner/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ansible-runner/default.nix b/pkgs/development/python-modules/ansible-runner/default.nix
index cb6bcffb7f5d..346907d999b6 100644
--- a/pkgs/development/python-modules/ansible-runner/default.nix
+++ b/pkgs/development/python-modules/ansible-runner/default.nix
@@ -13,8 +13,6 @@
   pexpect,
   python-daemon,
   pyyaml,
-  pythonOlder,
-  importlib-metadata,
 
   # tests
   addBinToPathHook,
@@ -58,8 +56,7 @@ buildPythonPackage rec {
     pexpect
     python-daemon
     pyyaml
-  ]
-  ++ lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
+  ];
 
   nativeCheckInputs = [
     addBinToPathHook
