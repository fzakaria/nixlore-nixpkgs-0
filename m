From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/systems: Add nodejs as emulator for pkgsCross.ghcjs
Date: Sun, 25 Jan 2026 23:20:18 +0000
Message-ID: <483800.patch.03a5813e98ab@nixpkgs.nixlore.dev>
In-Reply-To: <483800@nixpkgs.nixlore.dev>
References: <483800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483800/commits/03a5813e98abaf0ad97f5e358a37cf6114a8943c
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index f8bc6ac987b3..e04f079035db 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -389,6 +389,8 @@ let
               "${pkgs.qemu-user}/bin/qemu-${final.qemuArch}"
             else if final.isWasi then
               "${pkgs.wasmtime}/bin/wasmtime"
+            else if final.isGhcjs then
+              "${pkgs.nodejs-slim}/bin/node"
             else if final.isMmix then
               "${pkgs.mmixware}/bin/mmix"
             else
