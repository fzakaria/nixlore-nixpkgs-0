From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-required-mounts: fix eval errors due to builtins.toFile
Date: Wed, 25 Mar 2026 21:40:32 +0000
Message-ID: <503515.patch.51c3e2176a18@nixpkgs.nixlore.dev>
In-Reply-To: <503515@nixpkgs.nixlore.dev>
References: <503515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503515/commits/51c3e2176a1836870b55e1ff9a083c260c924f9c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-instantiate -A nix-required-mounts.tests` now passes (again)
---
 pkgs/by-name/ni/nix-required-mounts/closure.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-required-mounts/closure.nix b/pkgs/by-name/ni/nix-required-mounts/closure.nix
index 56b6253838eb..d4aadececf6d 100644
--- a/pkgs/by-name/ni/nix-required-mounts/closure.nix
+++ b/pkgs/by-name/ni/nix-required-mounts/closure.nix
@@ -8,6 +8,7 @@
   runCommand,
   python3Packages,
   allowedPatterns,
+  formats,
 }:
 runCommand "allowed-patterns.json"
   {
@@ -30,7 +31,7 @@ runCommand "allowed-patterns.json"
     ) (builtins.attrNames allowedPatterns);
     env = {
       storeDir = "${builtins.storeDir}/";
-      shallowConfigPath = builtins.toFile "shallow-config.json" (builtins.toJSON allowedPatterns);
+      shallowConfigPath = (formats.json { }).generate "shallow-config.json" allowedPatterns;
     };
   }
   ''
