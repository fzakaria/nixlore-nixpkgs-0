From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rbw: wrap with pinentry-curses for runtime PATH
Date: Sat, 30 May 2026 01:42:28 +0000
Message-ID: <525809.patch.5b3189afca09@nixpkgs.nixlore.dev>
In-Reply-To: <525809@nixpkgs.nixlore.dev>
References: <525809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525809/commits/5b3189afca099943ddcb12169f53d67d4ea7a9a2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rb/rbw/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/rb/rbw/package.nix b/pkgs/by-name/rb/rbw/package.nix
index 3939bfc34165..001efa41ae5e 100644
--- a/pkgs/by-name/rb/rbw/package.nix
+++ b/pkgs/by-name/rb/rbw/package.nix
@@ -6,7 +6,9 @@
   openssl,
   pkg-config,
   installShellFiles,
+  makeBinaryWrapper,
   bash,
+  pinentry-curses,
   # rbw-fzf
   withFzf ? false,
   fzf,
@@ -32,6 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
+    makeBinaryWrapper
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
 
@@ -68,6 +71,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm755 -t $out/bin bin/pass-import
     substituteInPlace $out/bin/pass-import \
       --replace pass ${pass}/bin/pass
+  ''
+  + ''
+    for bin in rbw rbw-agent; do
+      wrapProgram $out/bin/$bin \
+        --suffix PATH : ${lib.makeBinPath [ pinentry-curses ]}
+    done
   '';
 
   meta = {
