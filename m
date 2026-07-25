From: "Asa Paparo" <asapaparo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/userborn: fix cross compilation with userborn.static.enable
Date: Sat, 25 Jul 2026 04:26:06 +0000
Message-ID: <545490.patch.be5fbdd94f1b@nixpkgs.nixlore.dev>
In-Reply-To: <545490@nixpkgs.nixlore.dev>
References: <545490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545490/commits/be5fbdd94f1b07a5a708ea4d97340e79c86bd77d
X-GitHub-Login: anglesideangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.userborn.static = true` causes userborn to build
a `static-userborn` derivation, which directly referenced
`${cfg.package}`, which broke on cross compilation. This commit passes
`cfg.package` as a `nativeBuildInput` so it uses the proper spliced
pkgs, fixes #545478.
---
 nixos/modules/services/system/userborn.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
index eeb0f6a40f35..a6042c752c0d 100644
--- a/nixos/modules/services/system/userborn.nix
+++ b/nixos/modules/services/system/userborn.nix
@@ -36,8 +36,14 @@ let
 
   userbornConfigJson = pkgs.writeText "userborn.json" (builtins.toJSON userbornConfig);
   userbornStaticFiles =
-    pkgs.runCommand "static-userborn" { }
-      "mkdir -p $out; ${lib.getExe cfg.package} ${userbornConfigJson} $out";
+    pkgs.runCommand "static-userborn"
+      {
+        nativeBuildInputs = [ cfg.package ];
+      }
+      ''
+        mkdir -p $out
+        userborn ${userbornConfigJson} $out
+      '';
   previousConfigPath = "/var/lib/userborn/previous-userborn.json";
 
   immutableEtc = config.system.etc.overlay.enable && !config.system.etc.overlay.mutable;
