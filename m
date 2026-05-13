From: "NixClaw" <github@nixclaw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zeroclaw-web: use patch file for api-generated.ts stub
Date: Wed, 13 May 2026 06:49:10 +0000
Message-ID: <519665.patch.a8212a1ab771@nixpkgs.nixlore.dev>
In-Reply-To: <519665@nixpkgs.nixlore.dev>
References: <519665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519665/commits/a8212a1ab771579cf27b586867ec69a397ff836a
X-GitHub-Login: nixosclaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeroclaw/package.nix                |  2 +-
 .../zeroclaw-web/add-api-generated-stub.patch       | 13 +++++++++++++
 pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix   | 12 +-----------
 3 files changed, 15 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/by-name/ze/zeroclaw/zeroclaw-web/add-api-generated-stub.patch

diff --git a/pkgs/by-name/ze/zeroclaw/package.nix b/pkgs/by-name/ze/zeroclaw/package.nix
index bb9790a635b7..2339d4283612 100644
--- a/pkgs/by-name/ze/zeroclaw/package.nix
+++ b/pkgs/by-name/ze/zeroclaw/package.nix
@@ -58,7 +58,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/zeroclaw-labs/zeroclaw";
     changelog = "https://github.com/zeroclaw-labs/zeroclaw/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ nixosclaw ];
+    maintainers = with lib.maintainers; [ drupol nixosclaw ];
     mainProgram = "zeroclaw";
   };
 })
diff --git a/pkgs/by-name/ze/zeroclaw/zeroclaw-web/add-api-generated-stub.patch b/pkgs/by-name/ze/zeroclaw/zeroclaw-web/add-api-generated-stub.patch
new file mode 100644
index 000000000000..0c5636be177c
--- /dev/null
+++ b/pkgs/by-name/ze/zeroclaw/zeroclaw-web/add-api-generated-stub.patch
@@ -0,0 +1,13 @@
+diff --git a/src/lib/api-generated.ts b/src/lib/api-generated.ts
+new file mode 100644
+index 0000000..f6a1c72
+--- /dev/null
++++ b/src/lib/api-generated.ts
+@@ -0,0 +1,7 @@
++// Stub for Nix build: api-generated.ts is normally produced by
++// `cargo web gen-api` which runs the Rust gateway binary to emit an
++// OpenAPI spec and pipes it through openapi-typescript.  Since we
++// cannot run the gateway during the web build, provide minimal type
++// exports.  These are compile-time only and do not affect the bundle.
++export type paths = Record<string, never>;
++export type components = Record<string, never>;
diff --git a/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix b/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix
index a35f6a0c129e..e5bda498b036 100644
--- a/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix
+++ b/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix
@@ -12,17 +12,7 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-DVL9kov8y1Eh3BM2Rpw+KbTDL6/AvT/epknM2X/Gf3E=";
 
-  # api-generated.ts is normally produced by `cargo web gen-api` which runs
-  # the Rust gateway binary to emit an OpenAPI spec and pipes it through
-  # openapi-typescript. Since we can't run the gateway during the web build,
-  # provide a minimal stub — the re-exported types are compile-time only and
-  # do not affect the runtime bundle.
-  preBuild = ''
-    cat > src/lib/api-generated.ts << 'STUB'
-    export type paths = Record<string, never>;
-    export type components = Record<string, never>;
-    STUB
-  '';
+  patches = [ ./add-api-generated-stub.patch ];
 
   installPhase = ''
     runHook preInstall
