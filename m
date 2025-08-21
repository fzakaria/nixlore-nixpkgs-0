From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/40] blast-bin: move to by-name
Date: Thu, 21 Aug 2025 16:51:50 +0000
Message-ID: <435614.patch.cbc026c36ed4@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/cbc026c36ed4c8c1bfca29209b04cab8414260bc
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/blast/bin.nix             | 81 -------------------
 pkgs/by-name/bl/blast-bin/package.nix         | 81 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 81 insertions(+), 83 deletions(-)
 delete mode 100644 pkgs/applications/science/biology/blast/bin.nix
 create mode 100644 pkgs/by-name/bl/blast-bin/package.nix

diff --git a/pkgs/applications/science/biology/blast/bin.nix b/pkgs/applications/science/biology/blast/bin.nix
deleted file mode 100644
index 3f317d999fbc..000000000000
--- a/pkgs/applications/science/biology/blast/bin.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  python3,
-  perl,
-  blast,
-  autoPatchelfHook,
-  zlib,
-  bzip2,
-  glib,
-  libxml2,
-  coreutils,
-  sqlite,
-}:
-let
-  pname = "blast-bin";
-  version = "2.16.0";
-
-  srcs = {
-    x86_64-linux = fetchurl {
-      url = "https://ftp.ncbi.nlm.nih.gov/blast/executables/blast+/${version}/ncbi-blast-${version}+-x64-linux.tar.gz";
-      hash = "sha256-sLEwmMkB0jsyStFwDnRxu3QIp/f1F9dNX6rXEb526PQ=";
-    };
-    aarch64-linux = fetchurl {
-      url = "https://ftp.ncbi.nlm.nih.gov/blast/executables/blast+/${version}/ncbi-blast-${version}+-aarch64-linux.tar.gz";
-      hash = "sha256-1EeiMu08R9Glq8qRky4OTT5lQPLJcM7iaqUrmUOS4MI=";
-    };
-    x86_64-darwin = fetchurl {
-      url = "https://ftp.ncbi.nlm.nih.gov/blast/executables/blast+/${version}/ncbi-blast-${version}+-x64-macosx.tar.gz";
-      hash = "sha256-fu4edyD12q8G452ckrEl2Qct5+uB9JnABd7bCLkyMkw=";
-    };
-    aarch64-darwin = fetchurl {
-      url = "https://ftp.ncbi.nlm.nih.gov/blast/executables/blast+/${version}/ncbi-blast-${version}+-aarch64-macosx.tar.gz";
-      hash = "sha256-6NpPNLBCHaBRscLZ5fjh5Dv3bjjPk2Gh2+L7xEtiJNs=";
-    };
-  };
-  src = srcs.${stdenv.hostPlatform.system};
-in
-stdenv.mkDerivation {
-  inherit pname version src;
-
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
-
-  buildInputs = [
-    python3
-    perl
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    zlib
-    bzip2
-    glib
-    libxml2
-    sqlite
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 bin/* -t $out/bin
-
-    runHook postInstall
-  '';
-
-  preFixup = ''
-    substituteInPlace $out/bin/get_species_taxids.sh \
-      --replace /bin/rm ${coreutils}/bin/rm
-  '';
-
-  meta = with lib; {
-    inherit (blast.meta) description homepage license;
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "x86_64-darwin"
-      "aarch64-darwin"
-    ];
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    maintainers = with maintainers; [ natsukium ];
-  };
-}
diff --git a/pkgs/by-name/bl/blast-bin/package.nix b/pkgs/by-name/bl/blast-bin/package.nix
new file mode 100644
index 000000000000..3f317d999fbc
--- /dev/null
+++ b/pkgs/by-name/bl/blast-bin/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  python3,
+  perl,
+  blast,
+  autoPatchelfHook,
+  zlib,
+  bzip2,
+  glib,
+  libxml2,
+  coreutils,
+  sqlite,
+}:
+let
+  pname = "blast-bin";
+  version = "2.16.0";
+
+  srcs = {
+    x86_64-linux = fetchurl {
+      url = "https://ftp.ncbi.nlm.nih.gov/blast/executables/blast+/${version}/ncbi-blast-${version}+-x64-linux.tar.gz";
+      hash = "sha256-sLEwmMkB0jsyStFwDnRxu3QIp/f1F9dNX6rXEb526PQ=";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://ftp.ncbi.nlm.nih.gov/blast/executables/blast+/${version}/ncbi-blast-${version}+-aarch64-linux.tar.gz";
+      hash = "sha256-1EeiMu08R9Glq8qRky4OTT5lQPLJcM7iaqUrmUOS4MI=";
+    };
+    x86_64-darwin = fetchurl {
+      url = "https://ftp.ncbi.nlm.nih.gov/blast/executables/blast+/${version}/ncbi-blast-${version}+-x64-macosx.tar.gz";
+      hash = "sha256-fu4edyD12q8G452ckrEl2Qct5+uB9JnABd7bCLkyMkw=";
+    };
+    aarch64-darwin = fetchurl {
+      url = "https://ftp.ncbi.nlm.nih.gov/blast/executables/blast+/${version}/ncbi-blast-${version}+-aarch64-macosx.tar.gz";
+      hash = "sha256-6NpPNLBCHaBRscLZ5fjh5Dv3bjjPk2Gh2+L7xEtiJNs=";
+    };
+  };
+  src = srcs.${stdenv.hostPlatform.system};
+in
+stdenv.mkDerivation {
+  inherit pname version src;
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  buildInputs = [
+    python3
+    perl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    zlib
+    bzip2
+    glib
+    libxml2
+    sqlite
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 bin/* -t $out/bin
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    substituteInPlace $out/bin/get_species_taxids.sh \
+      --replace /bin/rm ${coreutils}/bin/rm
+  '';
+
+  meta = with lib; {
+    inherit (blast.meta) description homepage license;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ natsukium ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b64cc9b1c3b9..1ceb6ef03937 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14766,8 +14766,6 @@ with pkgs;
 
   blast = callPackage ../applications/science/biology/blast { };
 
-  blast-bin = callPackage ../applications/science/biology/blast/bin.nix { };
-
   cd-hit = callPackage ../applications/science/biology/cd-hit {
     inherit (llvmPackages) openmp;
   };
