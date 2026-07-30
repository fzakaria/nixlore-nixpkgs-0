From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] nixos-container: set pname and version
Date: Thu, 30 Jul 2026 22:39:39 +0000
Message-ID: <547573.patch.15f04744d9d1@nixpkgs.nixlore.dev>
In-Reply-To: <547573@nixpkgs.nixlore.dev>
References: <547573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547573/commits/15f04744d9d1b35d302c9d7e91684a9ccc874d8d
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-container/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-container/package.nix b/pkgs/by-name/ni/nixos-container/package.nix
index cd6da383696b..41c3b51ae2e3 100644
--- a/pkgs/by-name/ni/nixos-container/package.nix
+++ b/pkgs/by-name/ni/nixos-container/package.nix
@@ -8,9 +8,11 @@
   stateDirectory ? "/var/lib/nixos-containers",
   nixosTests,
   path,
+  lib,
 }:
 replaceVarsWith {
-  name = "nixos-container";
+  pname = "nixos-container";
+  version = lib.trivial.release;
   dir = "bin";
   isExecutable = true;
   src = ./nixos-container.pl;
