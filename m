From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxfmt: 0.61.0 -> 0.68.0
Date: Wed, 29 Jul 2026 00:37:59 +0000
Message-ID: <546891.patch.2e6a903106d5@nixpkgs.nixlore.dev>
In-Reply-To: <546891@nixpkgs.nixlore.dev>
References: <546891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546891/commits/2e6a903106d56eafd50bddbca57f22106ae2c126
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxfmt/package.nix | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ox/oxfmt/package.nix b/pkgs/by-name/ox/oxfmt/package.nix
index 3f147de85d47..bf0fbffdb195 100644
--- a/pkgs/by-name/ox/oxfmt/package.nix
+++ b/pkgs/by-name/ox/oxfmt/package.nix
@@ -21,25 +21,25 @@
 # A pure Rust build would lack the Prettier plugin functionality.
 stdenv.mkDerivation (finalAttrs: {
   pname = "oxfmt";
-  version = "0.61.0";
+  version = "0.68.0";
 
   src = fetchFromGitHub {
     owner = "oxc-project";
     repo = "oxc";
     tag = "oxfmt_v${finalAttrs.version}";
-    hash = "sha256-uXkAD4+B8ghUbti1ts1RO+Jc0wQlpovl6+JzZA1JaRk=";
+    hash = "sha256-BqBI+xOFDcsw4muiyh6TypA8msJfwTsQ/nC4B6AtiLE=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-eZAJdMDC09nE9n2Arh72ZZUQjmMFdA68rPCmH2tSx2w=";
+    hash = "sha256-1raDjWN2IvtschMmLgs9Twlxc4+XVIEZ+7pqkVUDOR8=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-WZ4eYwQNeDF55ax3mW5swKafCDeYG5rWPPzJk5f+H1k=";
+    hash = "sha256-A4HpPjyL5UTMlpQ7hT/f2zbbW3GOKBFXWpZNdPRM6/s=";
   };
 
   nativeBuildInputs = [
@@ -58,6 +58,22 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.OXC_VERSION = finalAttrs.version;
 
+  # @napi-rs/cli >= 3.8 reads the process start time and machine identity via
+  # host binaries while acquiring its filesystem reconciliation lock. The
+  # Darwin build sandbox denies those execs; Node raises them as synchronous
+  # `spawn EPERM` from execFile, which escapes napi's callback-based error
+  # handling. Point the lookups at a store no-op so the sandbox allows them.
+  # Empty output is treated as unverifiable identity and only disables stale
+  # lock detection.
+  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    for cli in node_modules/.pnpm/@napi-rs+cli@*/node_modules/@napi-rs/cli/dist/cli.js; do
+      substituteInPlace "$cli" \
+        --replace-fail '"/bin/ps"' '":"' \
+        --replace-fail '"/usr/sbin/ioreg"' '":"' \
+        --replace-fail '"/usr/sbin/sysctl"' '":"'
+    done
+  '';
+
   buildPhase = ''
     runHook preBuild
 
