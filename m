From: "Devan Carpenter" <devan@informatics.coop>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jolt: init at 0.8.26
Date: Thu, 12 Nov 2026 22:44:39 +0000
Message-ID: <587409.patch.4525f3247f9c@nixpkgs.nixlore.dev>
In-Reply-To: <587409@nixpkgs.nixlore.dev>
References: <587409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587409/commits/4525f3247f9ce7fa207c7fcc00d865334578d2df
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jolt/package.nix | 94 ++++++++++++++++++++++++++++++++
 1 file changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/jo/jolt/package.nix

diff --git a/pkgs/by-name/jo/jolt/package.nix b/pkgs/by-name/jo/jolt/package.nix
new file mode 100644
index 000000000000..81d83df20084
--- /dev/null
+++ b/pkgs/by-name/jo/jolt/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  git,
+  openssl,
+  cacert,
+  libuuid,
+  fetchFromGitHub,
+  chez,
+  pkg-config,
+  xxd,
+  zlib,
+  lz4,
+  ncurses,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jolt";
+  version = "0.8.26";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jolt-lang";
+    repo = "jolt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NT42ipahzqcnopz1Pd9WYRool9pypNRuK19HbE22AA4=";
+    fetchSubmodules = true;
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    git
+    makeWrapper
+    chez
+    pkg-config
+    xxd
+  ];
+
+  buildInputs = [
+    lz4
+    zlib
+    libuuid
+    ncurses
+    openssl
+  ];
+
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+    scheme --script host/chez/build-jolt.ss release target/release/jolt
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/bin"
+    install -m755 target/release/jolt "$out/bin/jolt"
+    mkdir -p "$out/share/doc/jolt"
+    cp LICENSE NOTICE "$out/share/doc/jolt/"
+    cp -R licenses "$out/share/doc/jolt/licenses"
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/jolt \
+      --prefix PATH : ${lib.makeBinPath [ git ]} \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          openssl
+          lz4
+          zlib
+        ]
+      } \
+      --set-default JOLT_OPENSSL_LIBDIR "${lib.makeLibraryPath [ openssl ]}" \
+      --set-default SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A Clojure implementation on Chez Scheme";
+    homepage = "https://github.com/jolt-lang/jolt";
+    license = lib.licenses.epl20;
+    maintainers = with lib.maintainers; [
+      dvn0
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "jolt";
+  };
+})
