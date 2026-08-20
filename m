From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.kornia-rs: speed up tests with xdist
Date: Thu, 20 Aug 2026 03:52:03 +0000
Message-ID: <554581.patch.08b9ff7e61ef@nixpkgs.nixlore.dev>
In-Reply-To: <554581@nixpkgs.nixlore.dev>
References: <554581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554581/commits/08b9ff7e61ef8613ddd9695199a4b5e580b002e7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From ~86.84s to ~58.07s
---
 pkgs/development/python-modules/kornia-rs/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/kornia-rs/default.nix b/pkgs/development/python-modules/kornia-rs/default.nix
index fc0a66fed68d..931f8c1b93da 100644
--- a/pkgs/development/python-modules/kornia-rs/default.nix
+++ b/pkgs/development/python-modules/kornia-rs/default.nix
@@ -10,6 +10,7 @@
 
   # tests
   numpy,
+  pytest-xdist,
   pytestCheckHook,
   torch,
 }:
@@ -51,6 +52,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     numpy
+    pytest-xdist
     pytestCheckHook
     torch
   ];
