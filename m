From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/32] python3Packages.modbus-connection: fix tests with tmodbus 0.6.2
Date: Sun, 06 Sep 2026 01:28:47 +0000
Message-ID: <560380.patch.a52c96abddcb@nixpkgs.nixlore.dev>
In-Reply-To: <560380@nixpkgs.nixlore.dev>
References: <560380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560380/commits/a52c96abddcb3fb348044b59d55c0528bfe9ff5d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/modbus-connection/default.nix       | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/modbus-connection/default.nix b/pkgs/development/python-modules/modbus-connection/default.nix
index b9573d1490c5..7499d6c24ffb 100644
--- a/pkgs/development/python-modules/modbus-connection/default.nix
+++ b/pkgs/development/python-modules/modbus-connection/default.nix
@@ -1,6 +1,7 @@
 {
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   gitMinimal,
   hatchling,
   lib,
@@ -24,6 +25,15 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-7k1JRIbxgN8EGbs6j0BxQiiqiBBq3s3OLUjJ7smd5hc=";
   };
 
+  patches = [
+    # https://github.com/home-assistant-libs/modbus-connection/pull/228
+    (fetchpatch {
+      name = "tmodbus-0.6.2-compat.patch";
+      url = "https://github.com/home-assistant-libs/modbus-connection/commit/34631716aaa0330f915ad58a351ddaaef123e7cf.patch";
+      hash = "sha256-Oi47zSOaTPTLhrErBF9LwzixLh6+UpUS5rOvGoQbL4w=";
+    })
+  ];
+
   nativeBuildInputs = [
     pyprojectVersionPatchHook
   ];
