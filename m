From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tun2proxy: Move the library files to the lib output
Date: Tue, 16 Dec 2025 14:15:48 +0000
Message-ID: <471358.patch.0363e8627973@nixpkgs.nixlore.dev>
In-Reply-To: <471358@nixpkgs.nixlore.dev>
References: <471358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471358/commits/0363e862797361d3fbd1ac162126016d58af0589
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tun2proxy/package.nix | 28 +++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/by-name/tu/tun2proxy/package.nix b/pkgs/by-name/tu/tun2proxy/package.nix
index dbe08f101647..3454f9bdedb0 100644
--- a/pkgs/by-name/tu/tun2proxy/package.nix
+++ b/pkgs/by-name/tu/tun2proxy/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchCrate,
+  rust-cbindgen,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -18,6 +20,32 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.GIT_HASH = "000000000000000000000000000000000000000000000000000";
 
+  nativeBuildInputs = [ rust-cbindgen ];
+
+  outputs = [
+    "out"
+    "dev"
+    "lib"
+  ];
+
+  postBuild = ''
+    cbindgen --config cbindgen.toml -o target/tun2proxy.h
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D target/${stdenv.hostPlatform.rust.rustcTarget}/release/tun2proxy-bin -t $out/bin
+    install -D target/${stdenv.hostPlatform.rust.rustcTarget}/release/udpgw-server -t $out/bin
+
+    install -D target/tun2proxy.h -t $dev/include
+
+    install -D target/${stdenv.hostPlatform.rust.rustcTarget}/release/libtun2proxy.a -t $lib/lib
+    install -D target/${stdenv.hostPlatform.rust.rustcTarget}/release/libtun2proxy${stdenv.hostPlatform.extensions.library} -t $lib/lib
+
+    runHook postInstall
+  '';
+
   meta = {
     homepage = "https://github.com/tun2proxy/tun2proxy";
     description = "Tunnel (TUN) interface for SOCKS and HTTP proxies";
