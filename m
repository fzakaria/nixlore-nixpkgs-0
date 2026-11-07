From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] darwin.linux-builder: keep private key out of store
Date: Sat, 07 Nov 2026 17:48:28 +0000
Message-ID: <584605.patch.d585497e47bd@nixpkgs.nixlore.dev>
In-Reply-To: <584605@nixpkgs.nixlore.dev>
References: <584605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584605/commits/d585497e47bd0bb30b303a9902f84974d8a7170f
X-GitHub-Login: HotelLima521
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 56988ff06491caf157f136c2abba12460ed5669b)
---
 nixos/modules/profiles/nix-builder-vm.nix | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/profiles/nix-builder-vm.nix b/nixos/modules/profiles/nix-builder-vm.nix
index f52b54eb52f8..d4abd7ce7643 100644
--- a/nixos/modules/profiles/nix-builder-vm.nix
+++ b/nixos/modules/profiles/nix-builder-vm.nix
@@ -208,11 +208,24 @@ in
           ''
         );
 
-        run-builder = hostPkgs.writeShellScriptBin "run-builder" ''
-          set -euo pipefail
-          KEYS="''${KEYS:-./keys}"
-          KEYS="$(${hostPkgs.nix}/bin/nix-store --add "$KEYS")" ${lib.getExe config.system.build.vm}
-        '';
+        mkRunBuilder =
+          vm:
+          hostPkgs.writeShellScriptBin "run-builder" ''
+            set -euo pipefail
+            KEYS="''${KEYS:-./keys}"
+
+            temporaryDirectory="$(${hostPkgs.coreutils}/bin/mktemp -d)"
+            trap '${hostPkgs.coreutils}/bin/rm -rf "$temporaryDirectory"' EXIT
+
+            # The guest needs only the public key. Store imports are world-readable.
+            ${hostPkgs.coreutils}/bin/install -Dm444 \
+              "$KEYS/${user}_${keyType}.pub" \
+              "$temporaryDirectory/keys/${user}_${keyType}.pub"
+
+            KEYS="$(${hostPkgs.nix}/bin/nix-store --add "$temporaryDirectory/keys")" ${lib.getExe vm}
+          '';
+
+        run-builder = mkRunBuilder config.system.build.vm;
 
       in
       hostPkgs.writeTextFile {
