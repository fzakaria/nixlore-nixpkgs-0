From: "Carl Sverre" <82591+carlsverre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] snouty: link against system sqlite
Date: Mon, 23 Nov 2026 21:24:54 +0000
Message-ID: <592270.patch.2323f6d732d8@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/2323f6d732d8fd273905b16b0c38f286ffe88a30
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargoSetupHook now sets LIBSQLITE3_SYS_USE_PKG_CONFIG for every Rust
build (#537108), so libsqlite3-sys links the system sqlite instead of
its bundled copy, and the build fails with `cannot find -lsqlite3`.
Add sqlite to buildInputs. snouty no longer depends on openssl, so drop
it.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sn/snouty/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sn/snouty/package.nix b/pkgs/by-name/sn/snouty/package.nix
index 6519351678d3..5d638602544e 100644
--- a/pkgs/by-name/sn/snouty/package.nix
+++ b/pkgs/by-name/sn/snouty/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   installShellFiles,
   pkg-config,
-  openssl,
+  sqlite,
   writableTmpDirAsHomeHook,
   cacert,
   podman,
@@ -34,11 +34,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    openssl
+    sqlite
   ];
 
-  env.OPENSSL_NO_VENDOR = true;
-
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd snouty \
       --bash <($out/bin/snouty completions bash) \
