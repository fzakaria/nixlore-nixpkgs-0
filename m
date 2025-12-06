From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] borgbackup: run versionCheckHook
Date: Sat, 06 Dec 2025 21:19:53 +0000
Message-ID: <468535.patch.99d9866454d4@nixpkgs.nixlore.dev>
In-Reply-To: <468535@nixpkgs.nixlore.dev>
References: <468535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468535/commits/99d9866454d4cd96465ab630e2a25c93d1fe3372
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4ed4b3cff61277d38c1d56c490bcb0c1f0ead9cc)
---
 pkgs/by-name/bo/borgbackup/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bo/borgbackup/package.nix b/pkgs/by-name/bo/borgbackup/package.nix
index 08d94ee273ac..ed5173f9dccb 100644
--- a/pkgs/by-name/bo/borgbackup/package.nix
+++ b/pkgs/by-name/bo/borgbackup/package.nix
@@ -13,6 +13,7 @@
   zstd,
   installShellFiles,
   nixosTests,
+  versionCheckHook,
 }:
 
 let
@@ -98,6 +99,7 @@ python.pkgs.buildPythonApplication rec {
     pytest-benchmark
     pytest-xdist
     pytestCheckHook
+    versionCheckHook
   ];
 
   pytestFlags = [
