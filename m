From: "Jack Wilsdon" <jack@wilsdon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.resampy: remove optuna from check inputs
Date: Sun, 23 Nov 2025 13:18:50 +0000
Message-ID: <464266.patch.408d35c96437@nixpkgs.nixlore.dev>
In-Reply-To: <464266@nixpkgs.nixlore.dev>
References: <464266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464266/commits/408d35c96437ced879f130346be8e52cb3b03ef6
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

optuna is only needed to run the filter creation script, which isn't
done during the check phase.
---
 pkgs/development/python-modules/resampy/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/resampy/default.nix b/pkgs/development/python-modules/resampy/default.nix
index 263a32e1e36d..68a7af9b6813 100644
--- a/pkgs/development/python-modules/resampy/default.nix
+++ b/pkgs/development/python-modules/resampy/default.nix
@@ -40,8 +40,7 @@ buildPythonPackage rec {
     pytest-cov-stub
     pytestCheckHook
     scipy
-  ]
-  ++ optional-dependencies.design;
+  ];
 
   disabledTests = lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [
     # crashing the interpreter
