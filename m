From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dataclass-factory: disable on python 3.14+
Date: Tue, 19 May 2026 08:33:17 +0000
Message-ID: <521865.patch.3a74b374b585@nixpkgs.nixlore.dev>
In-Reply-To: <521865@nixpkgs.nixlore.dev>
References: <521865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521865/commits/3a74b374b58542a8421d12500e11cf5d9d599c8d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dataclass-factory/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/dataclass-factory/default.nix b/pkgs/development/python-modules/dataclass-factory/default.nix
index fd7f1e2a1184..2a8b542ca99f 100644
--- a/pkgs/development/python-modules/dataclass-factory/default.nix
+++ b/pkgs/development/python-modules/dataclass-factory/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
   nose2,
   typing-extensions,
 }:
@@ -11,6 +12,9 @@ buildPythonPackage rec {
   version = "2.16";
   format = "setuptools";
 
+  # upstream 2.x branch abandoned since 2022; v3 was renamed to adaptix
+  disabled = pythonAtLeast "3.14";
+
   src = fetchFromGitHub {
     owner = "reagento";
     repo = "dataclass-factory";
