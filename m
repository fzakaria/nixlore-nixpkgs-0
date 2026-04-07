From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/48] nixos/top-level: use 'or false' for boot.isContainer read
Date: Tue, 07 Apr 2026 21:43:15 +0000
Message-ID: <507740.patch.9875b6fb5755@nixpkgs.nixlore.dev>
In-Reply-To: <507740@nixpkgs.nixlore.dev>
References: <507740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740/commits/9875b6fb57551cb4a2bd3e0cabe919a4281f38dc
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boot.isContainer is defined in virtualisation/nixos-containers.nix.
Guard reads so this module works without the containers module loaded.
---
 nixos/modules/system/activation/top-level.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 7ada1c4ae29f..a9607773de48 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -44,7 +44,7 @@ let
 
     printf "%s " "''${extraDependencies[@]}" > "$out/extra-dependencies"
 
-    ${optionalString (!config.boot.isContainer) ''
+    ${optionalString (!(config.boot.isContainer or false)) ''
       ${config.boot.bootspec.writer}
       ${optionalString config.boot.bootspec.enableValidation ''${config.boot.bootspec.validator} "$out/${config.boot.bootspec.filename}"''}
     ''}
