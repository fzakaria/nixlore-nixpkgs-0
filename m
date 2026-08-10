From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] oxlint: point napi-rs at store ps for Darwin sandbox builds
Date: Mon, 10 Aug 2026 20:24:33 +0000
Message-ID: <551257.patch.e377e72bdd3e@nixpkgs.nixlore.dev>
In-Reply-To: <551257@nixpkgs.nixlore.dev>
References: <551257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551257/commits/e377e72bdd3e1706a92ccb90e89915ad160af4c7
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxlint/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ox/oxlint/package.nix b/pkgs/by-name/ox/oxlint/package.nix
index 5fb41d4fcdf6..069ccd958d37 100644
--- a/pkgs/by-name/ox/oxlint/package.nix
+++ b/pkgs/by-name/ox/oxlint/package.nix
@@ -16,6 +16,7 @@
   rust-jemalloc-sys,
   tsgolint,
   versionCheckHook,
+  darwin,
 }:
 
 # Build with pnpm instead of buildRustPackage because the upstream npm CLI is the
@@ -61,6 +62,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.OXC_VERSION = finalAttrs.version;
 
+  # @napi-rs/cli >= 3.8 reads the process start time via `/bin/ps` while
+  # acquiring its filesystem reconciliation lock. The Darwin build sandbox
+  # denies that exec; Node raises it as a synchronous `spawn EPERM` from
+  # execFile, which escapes napi's callback-based error handling. Point the
+  # lookup at a store `ps` so the sandbox allows it. The result is only used
+  # to detect stale lock files.
+  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    for cli in node_modules/.pnpm/@napi-rs+cli@*/node_modules/@napi-rs/cli/dist/cli.js; do
+      substituteInPlace "$cli" \
+        --replace-fail '"/bin/ps"' '"${darwin.adv_cmds}/bin/ps"'
+    done
+  '';
+
   buildPhase = ''
     runHook preBuild
 
