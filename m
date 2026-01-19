From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/47] python3Packages.jupyter-client: remove superfluous pythonOlder
Date: Mon, 19 Jan 2026 15:53:23 +0000
Message-ID: <481668.patch.fd524724ac94@nixpkgs.nixlore.dev>
In-Reply-To: <481668@nixpkgs.nixlore.dev>
References: <481668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481668/commits/fd524724ac946bfb64547c5becdff981a56927f5
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyter-client/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-client/default.nix b/pkgs/development/python-modules/jupyter-client/default.nix
index 83d941cbdba6..4066a9f80b34 100644
--- a/pkgs/development/python-modules/jupyter-client/default.nix
+++ b/pkgs/development/python-modules/jupyter-client/default.nix
@@ -8,8 +8,6 @@
   pyzmq,
   tornado,
   traitlets,
-  pythonOlder,
-  importlib-metadata,
 }:
 
 buildPythonPackage rec {
@@ -31,8 +29,7 @@ buildPythonPackage rec {
     pyzmq
     tornado
     traitlets
-  ]
-  ++ lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
+  ];
 
   pythonImportsCheck = [ "jupyter_client" ];
 
