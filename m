From: "elysia" <3302843873@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code: fix darwin CA fallback without a shell environment
Date: Fri, 04 Dec 2026 07:19:28 +0000
Message-ID: <597377.patch.8c8f55ffc071@nixpkgs.nixlore.dev>
In-Reply-To: <597377@nixpkgs.nixlore.dev>
References: <597377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597377/commits/8c8f55ffc071a0e998c8255c8407b5def731cfe0
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/cl/claude-code/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index eff29ae15f31..b3b6ccb491c4 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -12,6 +12,7 @@
   procps,
   ripgrep,
   bubblewrap,
+  cacert,
   socat,
   zstd,
   versionCheckHook,
@@ -60,11 +61,17 @@ stdenv.mkDerivation (finalAttrs: {
       --set USE_BUILTIN_RIPGREP 0 \
       --set-default CLAUDE_CODE_CERT_STORE system \
       ${
-        # darwin reads from the keychain but not the provided roots from there. default to re-using nix's certs
+        # Darwin's system store omits built-in roots. Also provide Nix's CA bundle without a shell environment.
         lib.optionalString stdenv.hostPlatform.isDarwin ''
           --run ${lib.escapeShellArg ''
-            if [ -z "''${NODE_EXTRA_CA_CERTS:-}" ] && [ -n "''${NIX_SSL_CERT_FILE:-}" ]; then
-              export NODE_EXTRA_CA_CERTS="$NIX_SSL_CERT_FILE"
+            if [ -z "''${NODE_EXTRA_CA_CERTS:-}" ]; then
+              if [ -n "''${NIX_SSL_CERT_FILE:-}" ]; then
+                export NODE_EXTRA_CA_CERTS="$NIX_SSL_CERT_FILE"
+              elif [ -r /etc/ssl/certs/ca-certificates.crt ]; then
+                export NODE_EXTRA_CA_CERTS=/etc/ssl/certs/ca-certificates.crt
+              else
+                export NODE_EXTRA_CA_CERTS="${cacert}/etc/ssl/certs/ca-bundle.crt"
+              fi
             fi
           ''} \
         ''
