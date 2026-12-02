From: "Kohei Wada" <program3152019@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sandbox-runtime: build the apply-seccomp helper on Linux
Date: Wed, 02 Dec 2026 07:52:22 +0000
Message-ID: <596468.patch.06941c97edef@nixpkgs.nixlore.dev>
In-Reply-To: <596468@nixpkgs.nixlore.dev>
References: <596468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596468/commits/06941c97edefc6209b4cfac629528c8ff680b858
X-GitHub-Login: Kohei-Wada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sa/sandbox-runtime/package.nix | 40 +++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/pkgs/by-name/sa/sandbox-runtime/package.nix b/pkgs/by-name/sa/sandbox-runtime/package.nix
index a7cb075093ac..bbe59484c9bf 100644
--- a/pkgs/by-name/sa/sandbox-runtime/package.nix
+++ b/pkgs/by-name/sa/sandbox-runtime/package.nix
@@ -10,11 +10,29 @@
   # linux-only
   bubblewrap,
   socat,
+  libseccomp,
 
   versionCheckHook,
   nix-update-script,
 }:
 
+let
+  # srt looks for its seccomp helper at vendor/seccomp/{x64,arm64}/apply-seccomp
+  # and, without it, leaves Unix sockets unrestricted inside the sandbox.
+  seccompArch =
+    {
+      x86_64-linux = {
+        target = "x86_64";
+        dir = "x64";
+      };
+      aarch64-linux = {
+        target = "aarch64";
+        dir = "arm64";
+      };
+    }
+    .${stdenv.hostPlatform.system} or null;
+  buildSeccomp = seccompArch != null && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+in
 buildNpmPackage (finalAttrs: {
   pname = "sandbox-runtime";
   version = "0.0.83";
@@ -31,6 +49,28 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-di2CbKfrlpiJWUgqSmklG3Uz+yxVFsSU2kBVb0U2cy0=";
 
+  buildInputs = lib.optionals buildSeccomp [ libseccomp ];
+
+  # Same steps as upstream's vendor/seccomp/build.ts, which needs bun
+  postBuild = lib.optionalString buildSeccomp ''
+    pushd vendor/seccomp-src
+    $CC -O2 -o seccomp-unix-block seccomp-unix-block.c -lseccomp
+    for rules in unix namespaces; do
+      ./seccomp-unix-block $rules.bpf ${seccompArch.target} $rules
+    done
+    {
+      echo "static const unsigned char unix_block_bpf[] = {$(od -An -v -tu1 unix.bpf | xargs | tr ' ' ',')};"
+      echo "static const unsigned char namespace_block_bpf[] = {$(od -An -v -tu1 namespaces.bpf | xargs | tr ' ' ',')};"
+    } > unix-block-bpf.h
+    $CC -O2 -I. -o apply-seccomp apply-seccomp.c
+    popd
+  '';
+
+  postInstall = lib.optionalString buildSeccomp ''
+    install -Dm755 vendor/seccomp-src/apply-seccomp \
+      $out/lib/node_modules/@anthropic-ai/sandbox-runtime/vendor/seccomp/${seccompArch.dir}/apply-seccomp
+  '';
+
   postFixup =
     let
       runtimeDeps = [
