From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python3Packages.riden: fix version in pyproject.toml
Date: Wed, 17 Jun 2026 20:52:14 +0000
Message-ID: <532778.patch.66086b79bac2@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/66086b79bac26db5a0ca59bb61eaf98f7650242d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/riden/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/riden/default.nix b/pkgs/development/python-modules/riden/default.nix
index 2fa2f095aead..c0f35bfc1927 100644
--- a/pkgs/development/python-modules/riden/default.nix
+++ b/pkgs/development/python-modules/riden/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   modbus-tk,
   poetry-core,
+  pyprojectVersionPatchHook,
   pyserial,
   setuptools,
 }:
@@ -26,6 +27,10 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
   dependencies = [
     click
     modbus-tk
