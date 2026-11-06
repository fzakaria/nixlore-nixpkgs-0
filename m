From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxlint: 1.89.0 -> 1.91.0
Date: Fri, 06 Nov 2026 23:09:41 +0000
Message-ID: <584194.patch.a2be2b83103e@nixpkgs.nixlore.dev>
In-Reply-To: <584194@nixpkgs.nixlore.dev>
References: <584194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584194/commits/a2be2b83103eaabb4567a6b543107d8e68a60b0a
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.1-sol)
---
 pkgs/by-name/ox/oxlint/package.nix | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ox/oxlint/package.nix b/pkgs/by-name/ox/oxlint/package.nix
index 32df9598387c..ff1768e0b555 100644
--- a/pkgs/by-name/ox/oxlint/package.nix
+++ b/pkgs/by-name/ox/oxlint/package.nix
@@ -28,25 +28,25 @@ in
 # runs without an external linter, which leaves `jsPlugins` configs inert.
 stdenv.mkDerivation (finalAttrs: {
   pname = "oxlint";
-  version = "1.89.0";
+  version = "1.91.0";
 
   src = fetchFromGitHub {
     owner = "oxc-project";
     repo = "oxc";
     tag = "oxlint_v${finalAttrs.version}";
-    hash = "sha256-hXVly6d7iiW/7vQJxqM+X6jvS1dQEinMCCbJG8M9vuw=";
+    hash = "sha256-sWib0M9Myv5hHfrxOrxjRwRuphBUscgnbdtBOxfjTA8=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-4XhNEVojZ9eG9cILG/XTgW9HGalLWIgZ4jkh1ZOX42g=";
+    hash = "sha256-p61SGFyu4+CXKZn+gLbU5WEDhDqcGvF7vgqjw0Lfpkw=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
-    fetcherVersion = 4;
-    hash = "sha256-kmQdApe1GWX1zcVQ7NsGj2u2L3nZHZJotiD+OAEX5yA=";
+    fetcherVersion = 5;
+    hash = "sha256-en0DqsJPtDmBQbqBNDswNItCPYDntAz0S6UEgXPe+Gk=";
   };
 
   dontUseCmakeConfigure = true;
@@ -69,16 +69,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.OXC_VERSION = finalAttrs.version;
 
-  # @napi-rs/cli >= 3.8 reads the process start time via `/bin/ps` while
-  # acquiring its filesystem reconciliation lock. The Darwin build sandbox
-  # denies that exec; Node raises it as a synchronous `spawn EPERM` from
-  # execFile, which escapes napi's callback-based error handling. Point the
-  # lookup at a store `ps` so the sandbox allows it. The result is only used
-  # to detect stale lock files.
+  # Use store paths for napi's lock identity probes; Darwin's sandbox blocks
+  # execution of the hardcoded host tools.
   preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
     for cli in node_modules/.pnpm/@napi-rs+cli@*/node_modules/@napi-rs/cli/dist/cli.js; do
       substituteInPlace "$cli" \
-        --replace-fail '"/bin/ps"' '"${darwin.adv_cmds}/bin/ps"'
+        --replace-fail '"/bin/ps"' '"${lib.getExe' darwin.adv_cmds.ps "ps"}"' \
+        --replace-fail '"/usr/sbin/ioreg"' '"${lib.getExe' darwin.IOKitTools "ioreg"}"' \
+        --replace-fail '"/usr/sbin/sysctl"' '"${lib.getExe' darwin.system_cmds "sysctl"}"'
     done
   '';
 
@@ -149,7 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    description = "Collection of JavaScript tools written in Rust";
+    description = "High-performance linter for JavaScript and TypeScript";
     homepage = "https://github.com/oxc-project/oxc";
     changelog = "https://github.com/oxc-project/oxc/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
