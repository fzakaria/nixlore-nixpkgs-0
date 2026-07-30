From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] Revert "nixos-container: set pname and version"
Date: Thu, 30 Jul 2026 22:41:01 +0000
Message-ID: <547573.patch.812b012911ea@nixpkgs.nixlore.dev>
In-Reply-To: <547573@nixpkgs.nixlore.dev>
References: <547573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547573/commits/812b012911ea6f155120b0e94ed90fc4a4474e02
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-container/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-container/package.nix b/pkgs/by-name/ni/nixos-container/package.nix
index 41c3b51ae2e3..cd6da383696b 100644
--- a/pkgs/by-name/ni/nixos-container/package.nix
+++ b/pkgs/by-name/ni/nixos-container/package.nix
@@ -8,11 +8,9 @@
   stateDirectory ? "/var/lib/nixos-containers",
   nixosTests,
   path,
-  lib,
 }:
 replaceVarsWith {
-  pname = "nixos-container";
-  version = lib.trivial.release;
+  name = "nixos-container";
   dir = "bin";
   isExecutable = true;
   src = ./nixos-container.pl;
