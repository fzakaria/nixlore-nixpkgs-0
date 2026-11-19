From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickwit: 0.9.1 -> 0.9.3
Date: Thu, 19 Nov 2026 06:08:06 +0000
Message-ID: <582489.c7001281965@nixpkgs.nixlore.dev>
In-Reply-To: <582489@nixpkgs.nixlore.dev>
References: <582489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582489#issuecomment-7001281965
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds with these changes:

```diff
diff --git a/pkgs/by-name/qu/quickwit/package.nix b/pkgs/by-name/qu/quickwit/package.nix
index 20f4183759cf..8311c1fd4e2d 100644
--- a/pkgs/by-name/qu/quickwit/package.nix
+++ b/pkgs/by-name/qu/quickwit/package.nix
@@ -5,8 +5,18 @@
 
   # rust
   rustPlatform,
+  aws-lc,
+  cyrus_sasl,
+  libz,
+  lz4,
+  oniguruma,
+  openssl,
+  pkg-config,
   protobuf,
+  rdkafka,
   rust-jemalloc-sys,
+  sqlite,
+  zstd,
 
   # nodejs
   fetchYarnDeps,
@@ -55,7 +65,22 @@ in
 rustPlatform.buildRustPackage (finalAttrs: {
   inherit pname version src;
 
-  buildInputs = [ rust-jemalloc-sys ];
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+    cyrus_sasl
+    libz
+    lz4
+    oniguruma
+    openssl
+    rdkafka
+    rust-jemalloc-sys
+    sqlite
+    zstd
+  ];
 
   postPatch = ''
     substituteInPlace ./quickwit-ingest/build.rs \
@@ -75,9 +100,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--bin=quickwit"
   ];
 
+  cargoTestFlags = [
+    "--workspace"
+    # require network access
+    "--exclude quickwit-lambda-client"
+    "--exclude quickwit-serve"
+  ];
+
   preBuild = ''
-    mkdir -p quickwit-ui/build
-    cp -r ${quickwit-ui}/* quickwit-ui/build
+    rm -rf quickwit-ui/build
+    cp -r ${quickwit-ui}/lib/node_modules/quickwit-ui/public quickwit-ui/build
   '';
 
   env = {
```
With the change in preBuild it no longer tries to bundle 1.5 GB of node_modules in the binary..

It still fails some tests. Maybe that would be fixed when using nextest and the ci profile. Also I didn't check if all buildInputs are really required.
