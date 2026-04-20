From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cx-freeze: remove unused inputs, unbreak build on darwin
Date: Mon, 20 Apr 2026 12:17:58 +0000
Message-ID: <511726.patch.baf449ff8e53@nixpkgs.nixlore.dev>
In-Reply-To: <511726@nixpkgs.nixlore.dev>
References: <511726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511726/commits/baf449ff8e5382eeb324d9c04a09992858ddb548
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cx-freeze requires the codesign binary in the tests on darwin (only
aarch64).
---
 pkgs/development/python-modules/cx-freeze/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cx-freeze/default.nix b/pkgs/development/python-modules/cx-freeze/default.nix
index 0f9f1d7fc3b3..1e0f96586424 100644
--- a/pkgs/development/python-modules/cx-freeze/default.nix
+++ b/pkgs/development/python-modules/cx-freeze/default.nix
@@ -17,10 +17,7 @@
   patchelf,
   dmgbuild,
 
-  # tests
-  anyio,
-  bcrypt,
-
+  darwin,
   python,
   pytest-mock,
   pytestCheckHook,
@@ -82,6 +79,9 @@ buildPythonPackage rec {
     pytestCheckHook
     writableTmpDirAsHomeHook
     versionCheckHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.sigtool
   ];
 
   versionCheckProgram = "${placeholder "out"}/bin/cxfreeze";
