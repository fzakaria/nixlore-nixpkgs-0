From: "Adam Curtis" <adam.curtis.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] amtterm: 1.7-1-unstable-2023-10-27 -> 1.8
Date: Wed, 21 Oct 2026 13:13:54 +0000
Message-ID: <576828.patch.8e656e193471@nixpkgs.nixlore.dev>
In-Reply-To: <576828@nixpkgs.nixlore.dev>
References: <576828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576828/commits/8e656e193471bc8f41290f352e3888297ca56a0d
X-GitHub-Login: kallisti-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 doc/release-notes/rl-2611.section.md |  2 ++
 pkgs/by-name/am/amtterm/package.nix  | 47 +++++++++++++++++++++-------
 2 files changed, 37 insertions(+), 12 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 4cb16cd654be..1a2a2524cdf1 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -108,6 +108,8 @@
 
 - `hurl` has been updated to `8.x.x` which has some breaking changes. See [upstream changelog](https://github.com/Orange-OpenSource/hurl/releases/tag/8.0.0) for details.
 
+- `amtterm` has been updated to 1.8. `amtterm` and `amtider` now connect with TLS on port 16995 by default, and verify the certificate only when given `-C <cacert>`. Use `-P` to connect without TLS on port 16994 as before, for AMT that doesn't have TLS configured. AMT accepts only TLS from CSME 16.1 on. `amttool` no longer verifies certificates for HTTPS connections.
+
 - The existing `wasm32-wasi` target has become `wasm32-wasip1` and `pkgsCross.wasi32` has become `pkgsCross.wasm32-wasip1`, aligning with LLVM's nomenclature. Aliases are in place and old forms will continue to be parsed but there might be some breakage if you're relying on the exact form of these (e.g., in sysroot paths).
 
 - `sing-box` has been updated to 1.14.0, which has removed some deprecated options.  See [upstream documentation](https://sing-box.sagernet.org/migration/) for details and migration options.
diff --git a/pkgs/by-name/am/amtterm/package.nix b/pkgs/by-name/am/amtterm/package.nix
index c6ecd87cd74f..ff139d6161e6 100644
--- a/pkgs/by-name/am/amtterm/package.nix
+++ b/pkgs/by-name/am/amtterm/package.nix
@@ -1,10 +1,14 @@
 {
-  fetchFromGitHub,
+  fetchFromGitLab,
+  fetchpatch,
   lib,
   stdenv,
   makeWrapper,
+  glib,
+  gnutls,
   gtk3,
-  openssl,
+  meson,
+  ninja,
   perl,
   perlPackages,
   pkg-config,
@@ -14,14 +18,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "amtterm";
-  version = "1.7-1-unstable-2023-10-27";
+  version = "1.8";
 
   buildInputs =
     (with perlPackages; [
       perl
       SOAPLite
     ])
-    ++ [ openssl ]
+    ++ [
+      glib
+      gnutls
+    ]
 
     ++ lib.optionals withGamt [
       gtk3
@@ -29,27 +36,43 @@ stdenv.mkDerivation (finalAttrs: {
     ];
   nativeBuildInputs = [
     makeWrapper
+    meson
+    ninja
     pkg-config
   ];
 
-  src = fetchFromGitHub {
+  src = fetchFromGitLab {
     owner = "kraxel";
     repo = "amtterm";
-    rev = "ed5da502cbb150982ad982211ad9475414b8689a";
-    hash = "sha256-JwS2agmJJ6VcGLkNbkFRb5bzKV8el1DMDjalmLnOdE8=";
+    tag = "amtterm-${finalAttrs.version}-1";
+    hash = "sha256-RedbapQgbtAeUmrz8hwuKeFusl/ePSspOjZxW8XYaag=";
   };
 
-  makeFlags = [
-    "prefix=$(out)"
-    "STRIP="
-    "USE_OPENSSL=1"
+  patches = [
+    # In 1.8, plaintext connections fail and gamt ignores -C.
+    # https://gitlab.com/kraxel/amtterm/-/merge_requests/3
+    (fetchpatch {
+      name = "redir-set-connect-error-before-reporting.patch";
+      url = "https://gitlab.com/kraxel/amtterm/-/commit/5b79b25a7933ee4b770b892393f695d31cdaa44d.patch";
+      hash = "sha256-yJfwJoZPs/NDoETKd032XtozuVyi2+YETRVwmYNRWos=";
+    })
+    (fetchpatch {
+      name = "redir-fix-non-ssl-connections.patch";
+      url = "https://gitlab.com/kraxel/amtterm/-/commit/649f0654c598b2e8075a3b9f815fa693f4a171fe.patch";
+      hash = "sha256-4GRaSyBVAK2ETM8cz5VaXKWcpzNAVctK9PNDJ1OhxAI=";
+    })
+    (fetchpatch {
+      name = "gamt-use-ssl-when-c-is-given.patch";
+      url = "https://gitlab.com/kraxel/amtterm/-/commit/ec2ce0fad989b828c0529b0298d15745987a1092.patch";
+      hash = "sha256-NUbaZhi8KqC9CIPwN2GaBZhzz9GCxPKBB2jQT+wz6g8=";
+    })
   ];
 
   postInstall = "wrapProgram $out/bin/amttool --prefix PERL5LIB : $PERL5LIB";
 
   meta = {
     description = "Intel AMT® SoL client + tools";
-    homepage = "https://github.com/kraxel/amtterm";
+    homepage = "https://gitlab.com/kraxel/amtterm";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ kallisti-dev ];
     platforms = lib.platforms.linux;
