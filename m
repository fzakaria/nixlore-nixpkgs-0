From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] git-sign-nostr: init at 0.5.28
Date: Mon, 05 Oct 2026 15:36:53 +0000
Message-ID: <570552.patch.b9e347b5a1f9@nixpkgs.nixlore.dev>
In-Reply-To: <570552@nixpkgs.nixlore.dev>
References: <570552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570552/commits/b9e347b5a1f95da4834e5d41377bcd063d6e7788
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gi/git-sign-nostr/package.nix | 79 ++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-sign-nostr/package.nix

diff --git a/pkgs/by-name/gi/git-sign-nostr/package.nix b/pkgs/by-name/gi/git-sign-nostr/package.nix
new file mode 100644
index 000000000000..ba04287763d9
--- /dev/null
+++ b/pkgs/by-name/gi/git-sign-nostr/package.nix
@@ -0,0 +1,79 @@
+{
+  buzz-cli,
+  lib,
+  fetchpatch2,
+  runCommand,
+  rustPlatform,
+  gitMinimal,
+  makeBinaryWrapper,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "git-sign-nostr";
+  # Shares the Buzz workspace source and Cargo lockfile with buzz-cli.
+  inherit (buzz-cli)
+    version
+    src
+    cargoHash
+    preBuild
+    postPatch
+    ;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  patches = [
+    # Restore BIP-340 curve point validation under nostr 0.44 (block/buzz#6175).
+    # https://github.com/block/buzz/pull/8031
+    (fetchpatch2 {
+      name = "git-sign-nostr-restore-bip340-validation.patch";
+      url = "https://github.com/block/buzz/commit/82af7a7390853169e2fabb42cf4ae7f87e631dc0.patch?full_index=1";
+      includes = [ "crates/git-sign-nostr/*" ];
+      hash = "sha256-GlWyW2T8k/+fIs8dPI9sDnVdd52S8Eegi0yBGG4X37s=";
+    })
+  ];
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+  nativeCheckInputs = [ gitMinimal ];
+
+  cargoBuildFlags = [ "--package=git-sign-nostr" ];
+  cargoTestFlags = [ "--package=git-sign-nostr" ];
+
+  postInstall = ''
+    # A fallback: git normally runs this helper, and the user's git comes first.
+    wrapProgram $out/bin/git-sign-nostr \
+      --suffix PATH : ${lib.makeBinPath [ gitMinimal ]}
+  '';
+
+  passthru.tests.sign-and-verify =
+    runCommand "git-sign-nostr-sign-and-verify"
+      {
+        nativeBuildInputs = [
+          finalAttrs.finalPackage
+          gitMinimal
+        ];
+      }
+      ''
+        export HOME=$TMPDIR
+        git init -q repo && cd repo
+        git config user.name test
+        git config user.email test@example.com
+        git config gpg.format x509
+        git config gpg.x509.program git-sign-nostr
+        # Test-only key (secret key 1).
+        git config user.signingkey 79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798
+        NOSTR_PRIVATE_KEY=0000000000000000000000000000000000000000000000000000000000000001 git commit -q -S --allow-empty -m test
+        # Quoted: stdenv enables nullglob, which would drop an unquoted `%G?`.
+        test "$(git log -1 --format='%G?')" = G
+        touch $out
+      '';
+
+  meta = {
+    description = "NIP-GS git commit/tag signing program using Nostr secp256k1 keys";
+    homepage = "https://github.com/block/buzz";
+    license = lib.licenses.asl20;
+    mainProgram = "git-sign-nostr";
+    maintainers = with lib.maintainers; [ kleinbem ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
