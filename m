From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems: fix path to wine executable
Date: Tue, 10 Feb 2026 20:21:28 +0000
Message-ID: <489196.patch.4255fb08c94d@nixpkgs.nixlore.dev>
In-Reply-To: <489196@nixpkgs.nixlore.dev>
References: <489196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489196/commits/4255fb08c94dac6d74def7c87fb8676b220b15e9
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index e04f079035db..534af380738d 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -384,7 +384,7 @@ let
             if pkgs.stdenv.hostPlatform.canExecute final then
               lib.getExe (pkgs.writeShellScriptBin "exec" ''exec "$@"'')
             else if final.isWindows then
-              "${wine}/bin/wine${optionalString (final.parsed.cpu.bits == 64) "64"}"
+              "${wine}/bin/wine"
             else if final.isLinux && pkgs.stdenv.hostPlatform.isLinux && final.qemuArch != null then
               "${pkgs.qemu-user}/bin/qemu-${final.qemuArch}"
             else if final.isWasi then
