From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.apex: add missing ninja build dependency
Date: Fri, 29 May 2026 09:32:11 +0000
Message-ID: <525504.patch.477cd352f0e4@nixpkgs.nixlore.dev>
In-Reply-To: <525504@nixpkgs.nixlore.dev>
References: <525504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525504/commits/477cd352f0e48956cf8435b8151f6804781f2791
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apex/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/apex/default.nix b/pkgs/development/python-modules/apex/default.nix
index 57c4c1fe2316..cabaffcd23a3 100644
--- a/pkgs/development/python-modules/apex/default.nix
+++ b/pkgs/development/python-modules/apex/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
 
   # build-system
+  ninja,
   setuptools,
   torch,
 
@@ -92,6 +93,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   '';
 
   build-system = [
+    ninja
     setuptools
     torch
   ];
