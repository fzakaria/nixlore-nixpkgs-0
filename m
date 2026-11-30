From: "cfinn" <cfinn68916@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] overpass-api: init at 0-unstable-2026-10-29
Date: Mon, 30 Nov 2026 23:03:37 +0000
Message-ID: <595836.patch.88945c848b03@nixpkgs.nixlore.dev>
In-Reply-To: <595836@nixpkgs.nixlore.dev>
References: <595836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595836/commits/88945c848b035aebee2e3b6a04fa437772171052
X-GitHub-Login: cfinn68916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cfinn <cfinn68916@proton.me>
---
 pkgs/by-name/ov/overpass-api/package.nix | 105 +++++++++++++++++++++++
 1 file changed, 105 insertions(+)
 create mode 100644 pkgs/by-name/ov/overpass-api/package.nix

diff --git a/pkgs/by-name/ov/overpass-api/package.nix b/pkgs/by-name/ov/overpass-api/package.nix
new file mode 100644
index 000000000000..e87ad61a12ed
--- /dev/null
+++ b/pkgs/by-name/ov/overpass-api/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  makeWrapper,
+  zlib,
+  lz4,
+  expat,
+  osmium-tool,
+  aria2,
+  bzip2,
+  curl,
+  getopt,
+  gawk,
+  gzip,
+  logrotate,
+  rsync,
+  inotify-tools,
+  bash,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "overpass-api";
+  version = "0-unstable-2026-10-29";
+
+  src = fetchFromGitHub {
+    owner = "b1tw153";
+    repo = "Overpass-API";
+    rev = "fbb5726ad52ffb329002509e74b39fbbd10f804e";
+    hash = "sha256-LotvpovLDnG2T2wxKb+uwB9qDbtTk3TnqpQVmvtlw30=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    autoreconfHook
+    makeWrapper
+  ];
+
+  configureFlags = [
+    "--enable-lz4"
+  ];
+
+  enableParallelBuilding = true;
+  __structuredAttrs = true;
+  sourceRoot = "/build/source/src";
+
+  buildInputs = [
+    zlib
+    lz4
+    expat
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/{bin,libexec/overpass/{cgi-bin,bin}}
+    cp -r cgi-bin/* "$out/libexec/overpass/cgi-bin/"
+    cp -r bin/* "$out/libexec/overpass/bin/"
+    chmod +x $out/libexec/overpass/{cgi-bin,bin}/*
+    cp bin/osm3s_query $out/bin/overpass_osm3s_query
+    chmod +x $out/bin/overpass_osm3s_query
+
+    makeWrapper $out/libexec/overpass/bin/import_osm_data.sh $out/bin/overpass_import_osm_data --prefix PATH : ${
+      lib.makeBinPath [
+        bash
+        getopt
+        osmium-tool
+        aria2
+        bzip2
+        curl
+      ]
+    }
+    makeWrapper $out/libexec/overpass/bin/download_clone.sh $out/bin/overpass_download_clone --prefix PATH : ${
+      lib.makeBinPath [
+        bash
+        getopt
+        aria2
+        curl
+        gawk
+      ]
+    }
+    makeWrapper $out/libexec/overpass/bin/run_osm3s.sh $out/bin/overpass_run_osm3s --prefix PATH : ${
+      lib.makeBinPath [
+        bash
+        getopt
+        curl
+        gawk
+        gzip
+        logrotate
+        rsync
+        inotify-tools
+      ]
+    }
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "API to perform queries on OpenStreetMap data";
+    homepage = "https://github.com/b1tw153/Overpass-API";
+    license = lib.licenses.agpl3Plus;
+    platforms = lib.platforms.unix;
+    mainProgram = "overpass_run_osm3s";
+    maintainers = [ lib.maintainers.cfinn ];
+  };
+})
