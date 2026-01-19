From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/47] python3Packages.falcon: remove superfluous pythonOlder
Date: Mon, 19 Jan 2026 15:53:17 +0000
Message-ID: <481668.patch.57719aaa3976@nixpkgs.nixlore.dev>
In-Reply-To: <481668@nixpkgs.nixlore.dev>
References: <481668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481668/commits/57719aaa3976734b1fb71df09b53e4a1c23f1501
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/falcon/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/falcon/default.nix b/pkgs/development/python-modules/falcon/default.nix
index 80e7609f4e15..8b9a2898cd73 100644
--- a/pkgs/development/python-modules/falcon/default.nix
+++ b/pkgs/development/python-modules/falcon/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   pythonAtLeast,
-  pythonOlder,
   isPyPy,
   fetchFromGitHub,
 
@@ -21,7 +20,6 @@
   pyyaml,
   rapidjson,
   requests,
-  testtools,
   ujson,
   uvicorn,
   websockets,
@@ -72,8 +70,7 @@ buildPythonPackage rec {
     msgpack
     mujson
     ujson
-  ]
-  ++ lib.optionals (pythonOlder "3.10") [ testtools ];
+  ];
 
   enabledTestPaths = [ "tests" ];
 
