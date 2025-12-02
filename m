From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] borgbackup: run versionCheckHook
Date: Tue, 02 Dec 2025 19:50:21 +0000
Message-ID: <467244.patch.4ed4b3cff612@nixpkgs.nixlore.dev>
In-Reply-To: <467244@nixpkgs.nixlore.dev>
References: <467244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467244/commits/4ed4b3cff61277d38c1d56c490bcb0c1f0ead9cc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/borgbackup/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bo/borgbackup/package.nix b/pkgs/by-name/bo/borgbackup/package.nix
index a622d94fa9f1..035a28d2f0c6 100644
--- a/pkgs/by-name/bo/borgbackup/package.nix
+++ b/pkgs/by-name/bo/borgbackup/package.nix
@@ -14,6 +14,7 @@
   installShellFiles,
   nixosTests,
   nix-update-script,
+  versionCheckHook,
 }:
 
 let
@@ -99,6 +100,7 @@ python.pkgs.buildPythonApplication rec {
     pytest-benchmark
     pytest-xdist
     pytestCheckHook
+    versionCheckHook
   ];
 
   pytestFlags = [
