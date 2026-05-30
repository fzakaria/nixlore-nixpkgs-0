From: "Bohdan Tkachenko" <bohdan@tkachenko.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-cli: fix command sandbox on Linux
Date: Sat, 30 May 2026 16:59:24 +0000
Message-ID: <526033.patch.0338e9e3c71d@nixpkgs.nixlore.dev>
In-Reply-To: <526033@nixpkgs.nixlore.dev>
References: <526033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526033/commits/0338e9e3c71d8458d599dbd7776678d220949ed8
X-GitHub-Login: BohdanTkachenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

agy runs agent commands inside an nsjail that bind-mounts only the host's
/lib, /lib64 and the directories on $PATH. On NixOS agy's glibc interpreter
lives in /nix/store, which is on none of those, so the jail cannot exec it
and command execution fails; agy then falls back to running unsandboxed on
the host.

Wrap agy to put /nix/store on $PATH, which makes nsjail bind-mount the store
into the jail so the interpreter and every tool/library resolve and sandboxed
execution works. The store is world-readable and, by Nix convention, holds no
plaintext secrets, and contains only subdirectories so it is a no-op for
normal $PATH lookup. nsjail is Linux-only, so the wrapper is gated on
stdenv.isLinux.

Assisted-by: Claude Opus 4.8 (1M context)
---
 pkgs/by-name/an/antigravity-cli/package.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
index 763777c444ee..a3df526d59f4 100644
--- a/pkgs/by-name/an/antigravity-cli/package.nix
+++ b/pkgs/by-name/an/antigravity-cli/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchurl,
   autoPatchelfHook,
+  makeBinaryWrapper,
   versionCheckHook,
 }:
 let
@@ -38,7 +39,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   sourceRoot = ".";
 
-  nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isElf [ autoPatchelfHook ];
+  nativeBuildInputs = lib.optionals stdenvNoCC.isLinux [
+    autoPatchelfHook
+    makeBinaryWrapper
+  ];
 
   dontConfigure = true;
   dontBuild = true;
@@ -51,6 +55,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  # agy runs agent commands inside its own nsjail, which bind-mounts only the
+  # host's /lib, /lib64 and every directory on $PATH. On NixOS the binary's
+  # glibc interpreter lives in /nix/store (on none of those), so the jail cannot
+  # exec it and command execution fails; agy then falls back to running
+  # unsandboxed on the host. Putting /nix/store on $PATH makes nsjail bind-mount
+  # the store into the jail so the interpreter and every tool/library resolve.
+  postFixup = lib.optionalString stdenvNoCC.isLinux ''
+    wrapProgram $out/bin/agy --suffix PATH : /nix/store
+  '';
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
