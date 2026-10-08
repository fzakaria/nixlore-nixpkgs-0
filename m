From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] git-credential-nostr: init at 0.5.28
Date: Thu, 08 Oct 2026 13:10:49 +0000
Message-ID: <571723.patch.283b73168c27@nixpkgs.nixlore.dev>
In-Reply-To: <571723@nixpkgs.nixlore.dev>
References: <571723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571723/commits/283b73168c279634b8f28e1344082e4a882f8cc8
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../gi/git-credential-nostr/package.nix       | 64 +++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-credential-nostr/package.nix

diff --git a/pkgs/by-name/gi/git-credential-nostr/package.nix b/pkgs/by-name/gi/git-credential-nostr/package.nix
new file mode 100644
index 000000000000..168c8e8da48f
--- /dev/null
+++ b/pkgs/by-name/gi/git-credential-nostr/package.nix
@@ -0,0 +1,64 @@
+{
+  buzz-cli,
+  lib,
+  jq,
+  runCommand,
+  rustPlatform,
+  gitMinimal,
+  makeBinaryWrapper,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "git-credential-nostr";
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
+  nativeBuildInputs = [ makeBinaryWrapper ];
+  nativeCheckInputs = [ gitMinimal ];
+
+  cargoBuildFlags = [ "--package=git-credential-nostr" ];
+  cargoTestFlags = [ "--package=git-credential-nostr" ];
+
+  postInstall = ''
+    # A fallback: git normally runs this helper, and the user's git comes first.
+    wrapProgram $out/bin/git-credential-nostr \
+      --suffix PATH : ${lib.makeBinPath [ gitMinimal ]}
+  '';
+
+  passthru.tests.nip98-credential =
+    runCommand "git-credential-nostr-nip98"
+      {
+        nativeBuildInputs = [
+          finalAttrs.finalPackage
+          jq
+        ];
+      }
+      ''
+        # Test-only key (secret key 1).
+        printf 'capability[]=authtype\nprotocol=https\nhost=example.com\npath=git/o/r.git\nwwwauth[]=Nostr method="POST"\n\n' \
+          | NOSTR_PRIVATE_KEY=0000000000000000000000000000000000000000000000000000000000000001 git-credential-nostr get > reply
+        grep -Fx 'authtype=Nostr' reply
+        sed -n 's/^credential=//p' reply | base64 -d > event.json
+        jq -e '.kind == 27235 and .pubkey == "79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798"' event.json
+        jq -e 'any(.tags[]; . == ["u", "https://example.com/git/o/r.git"])' event.json
+        touch $out
+      '';
+
+  meta = {
+    description = "Git credential helper producing NIP-98 authentication headers for Nostr git repositories";
+    homepage = "https://github.com/block/buzz";
+    license = lib.licenses.asl20;
+    mainProgram = "git-credential-nostr";
+    maintainers = with lib.maintainers; [ kleinbem ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
