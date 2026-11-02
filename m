From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.linux-builder: keep private key out of store
Date: Mon, 02 Nov 2026 14:43:21 +0000
Message-ID: <582262.patch.56988ff06491@nixpkgs.nixlore.dev>
In-Reply-To: <582262@nixpkgs.nixlore.dev>
References: <582262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582262/commits/56988ff06491caf157f136c2abba12460ed5669b
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/nix-builder.nix | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/profiles/nix-builder.nix b/nixos/modules/profiles/nix-builder.nix
index 7d1a658f07c1..f5858b1fdd22 100644
--- a/nixos/modules/profiles/nix-builder.nix
+++ b/nixos/modules/profiles/nix-builder.nix
@@ -200,11 +200,24 @@ in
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
