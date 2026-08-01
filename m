From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.radixtarget: enable tests
Date: Sat, 01 Aug 2026 22:08:34 +0000
Message-ID: <548240.patch.524f87afe01c@nixpkgs.nixlore.dev>
In-Reply-To: <548240@nixpkgs.nixlore.dev>
References: <548240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548240/commits/524f87afe01c7756533b6c22ec007ed8d02b5450
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/radixtarget/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/radixtarget/default.nix b/pkgs/development/python-modules/radixtarget/default.nix
index 9611acbd5de1..dde4501a1af6 100644
--- a/pkgs/development/python-modules/radixtarget/default.nix
+++ b/pkgs/development/python-modules/radixtarget/default.nix
@@ -5,6 +5,7 @@
   fetchPypi,
   nix-update-script,
   poetry-core,
+  pytestCheckHook,
   rustc,
   rustPlatform,
 }:
@@ -38,6 +39,15 @@ buildPythonPackage (finalAttrs: {
     rustc
   ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  preCheck = ''
+    cp -r radixtarget/test ./
+    rm -rf radixtarget
+  '';
+
+  pytestFlags = [ "test" ];
+
   pythonImportsCheck = [ "radixtarget" ];
 
   passthru.updateScript = nix-update-script { };
