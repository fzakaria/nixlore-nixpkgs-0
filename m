From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] openapv: enable MinGW builds
Date: Sat, 03 Jan 2026 16:07:44 +0000
Message-ID: <476638.patch.1fbcc0ba9f28@nixpkgs.nixlore.dev>
In-Reply-To: <476638@nixpkgs.nixlore.dev>
References: <476638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638/commits/1fbcc0ba9f28230bf6c4e6b71e75999ea019835e
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openapv links pthreads on MinGW and needs a usable pkg-config file for consumers.

- Add winpthreads and link with -lpthread
- Move installed libs into /lib so -loapv works
- Regenerate oapv.pc with correct include/lib dirs (and MinGW pthread private libs)

Reference: MSYS2 mingw-w64-openapv packaging.
---
 pkgs/by-name/op/openapv/package.nix | 47 +++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/pkgs/by-name/op/openapv/package.nix b/pkgs/by-name/op/openapv/package.nix
index f2ce7d4eb7dc..735ed1a6c641 100644
--- a/pkgs/by-name/op/openapv/package.nix
+++ b/pkgs/by-name/op/openapv/package.nix
@@ -4,6 +4,7 @@
   writeText,
   fetchFromGitHub,
   cmake,
+  windows,
   nix-update-script,
 }:
 let
@@ -28,6 +29,52 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  # openapv uses CMake Threads and links with -lpthread on MinGW.
+  # MSYS2 provides a working mingw-w64-openapv package; in nixpkgs the pthread
+  # provider is `windows.pthreads` (winpthreads).
+  buildInputs = lib.optionals stdenv.hostPlatform.isMinGW [ windows.pthreads ];
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isMinGW "-lpthread";
+
+  postInstall = ''
+    # Upstream installs libraries under $out/lib/oapv[/import], but consumers
+    # (including FFmpeg's configure checks) expect -L$out/lib -loapv to work.
+    if [ -d "$out/lib/oapv" ]; then
+      if [ -e "$out/lib/oapv/liboapv.a" ]; then
+        mv "$out/lib/oapv/liboapv.a" "$out/lib/"
+      fi
+      if [ -d "$out/lib/oapv/import" ]; then
+        shopt -s nullglob
+        for f in "$out/lib/oapv/import/"liboapv*.dll.a; do
+          mv "$f" "$out/lib/"
+        done
+        shopt -u nullglob
+      fi
+    fi
+  '';
+
+  postFixup = ''
+    # Fix broken paths produced by upstream oapv.pc generation (double prefix and
+    # include dir pointing at .../include/oapv). Keep it minimal and correct.
+    cat > "$out/lib/pkgconfig/oapv.pc" <<'EOF'
+prefix=@prefix@
+exec_prefix=''${prefix}
+libdir=''${prefix}/lib
+includedir=''${prefix}/include
+
+Name: oapv
+Description: Advanced Professional Video Codec
+Version: @version@
+Libs: -L''${libdir} -loapv
+Libs.private: -lm@pthread@
+Cflags: -I''${includedir}
+EOF
+
+    substituteInPlace "$out/lib/pkgconfig/oapv.pc" \
+      --replace-fail "@prefix@" "$out" \
+      --replace-fail "@version@" "${finalAttrs.version}" \
+      --replace-fail "@pthread@" "${lib.optionalString stdenv.hostPlatform.isMinGW " -lpthread"}"
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
