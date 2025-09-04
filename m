From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbcsr: split outputs -> out, dev
Date: Thu, 04 Sep 2025 12:35:57 +0000
Message-ID: <440143.patch.c06b84d8ce43@nixpkgs.nixlore.dev>
In-Reply-To: <440143@nixpkgs.nixlore.dev>
References: <440143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440143/commits/c06b84d8ce43b71871b43bce0b47c90ac7bb5141
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids big run time closures of packages that use dbcsr,
such as cp2k.
---
 pkgs/by-name/db/dbcsr/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/db/dbcsr/package.nix b/pkgs/by-name/db/dbcsr/package.nix
index 0fdcc217eb6d..9b1a38e8cc86 100644
--- a/pkgs/by-name/db/dbcsr/package.nix
+++ b/pkgs/by-name/db/dbcsr/package.nix
@@ -38,6 +38,11 @@ stdenv.mkDerivation rec {
       --replace 'COMMAND ''${Python_EXECUTABLE} ''${FYPP_EXECUTABLE}' 'COMMAND ''${FYPP_EXECUTABLE}'
   '';
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   nativeBuildInputs = [
     gfortran
     python3
