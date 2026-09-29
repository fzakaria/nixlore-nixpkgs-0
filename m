From: "Devan Carpenter" <devan@informatics.coop>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdht: init at 0.28
Date: Tue, 29 Sep 2026 19:53:58 +0000
Message-ID: <568362.patch.eb90c3b8f2f2@nixpkgs.nixlore.dev>
In-Reply-To: <568362@nixpkgs.nixlore.dev>
References: <568362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568362/commits/eb90c3b8f2f2b248fead2a5749fcb84910acc16f
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdht/package.nix | 48 ++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/li/libdht/package.nix

diff --git a/pkgs/by-name/li/libdht/package.nix b/pkgs/by-name/li/libdht/package.nix
new file mode 100644
index 000000000000..01b752817460
--- /dev/null
+++ b/pkgs/by-name/li/libdht/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libdht";
+  version = "0.28";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jech";
+    repo = "dht";
+    tag = "dht-${finalAttrs.version}";
+    hash = "sha256-ThatRVb+ykOvYbpEj7gr9iDbQKE2BSBAChEb5EqH9Fc=";
+  };
+
+  strictDeps = true;
+
+  # Upstream ships a Makefile that builds a test binary, not a
+  # library, so build the shared object directly. dht.c leaves four
+  # symbols for the application to supply; -shared allows that.
+  buildPhase = ''
+    runHook preBuild
+    $CC $NIX_CFLAGS_COMPILE -fPIC -Wall -c -o dht.o dht.c
+    $CC -shared -Wl,-soname,libdht.so.0 -o libdht.so.0 dht.o
+    runHook postBuild
+  '';
+
+  # No install target in upstream's Makefile either.
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 libdht.so.0 $out/lib/libdht.so.0
+    ln -s libdht.so.0 $out/lib/libdht.so
+    install -Dm644 dht.h $out/include/dht/dht.h
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "BitTorrent DHT library";
+    homepage = "https://www.irif.fr/~jch/software/bittorrent/";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      dvn0
+    ];
+  };
+})
