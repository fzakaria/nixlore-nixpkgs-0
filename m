From: "lzutao" <taolzu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ceccomp: init at 3.5
Date: Mon, 17 Nov 2025 14:46:21 +0000
Message-ID: <462592.patch.9a070cea0c93@nixpkgs.nixlore.dev>
In-Reply-To: <462592@nixpkgs.nixlore.dev>
References: <462592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462592/commits/9a070cea0c9389c583c5f93985dcb1678694feeb
X-GitHub-Login: tesuji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add configuration for installing doc and locales.
---
 pkgs/by-name/ce/ceccomp/package.nix | 71 +++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/ce/ceccomp/package.nix

diff --git a/pkgs/by-name/ce/ceccomp/package.nix b/pkgs/by-name/ce/ceccomp/package.nix
new file mode 100644
index 000000000000..7474bece6466
--- /dev/null
+++ b/pkgs/by-name/ce/ceccomp/package.nix
@@ -0,0 +1,71 @@
+{
+  withLocales ? true,
+  withDocs ? true,
+
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libseccomp,
+  python3,
+  flock,
+  asciidoctor,
+  gettext,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ceccomp";
+  version = "3.5";
+
+  src = fetchFromGitHub {
+    owner = "dbgbgtf1";
+    repo = "Ceccomp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TVRYWRkrXlSgGXL2KtFsFx26ncf77QE+edZvv2HtVkg=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libseccomp
+    python3
+    flock
+  ]
+  ++ lib.optionals withDocs [
+    asciidoctor
+  ]
+  ++ lib.optionals withLocales [
+    gettext
+  ];
+
+  configureFlags = [
+    "--prefix=$out"
+    "--packager=Nix"
+  ]
+  ++ lib.optionals (!withDocs) [ "--without-doc" ]
+  ++ lib.optionals (!withLocales) [ "--without-i18n" ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    python ./configure ${lib.concatStringsSep " " finalAttrs.configureFlags}
+
+    runHook postConfigure
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "A tool to analyze seccomp filters like `seccomp-tools` but in C";
+    homepage = "https://github.com/dbgbgtf1/Ceccomp";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      tesuji
+      RocketDev
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "ceccomp";
+  };
+})
