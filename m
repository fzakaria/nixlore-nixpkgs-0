From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] krunvm: migrate to by-name
Date: Sat, 13 Jun 2026 18:14:53 +0000
Message-ID: <531432.patch.32c97dd4e385@nixpkgs.nixlore.dev>
In-Reply-To: <531432@nixpkgs.nixlore.dev>
References: <531432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531432/commits/32c97dd4e385f4f33b93fd00e8a9718509526d37
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 .../virtualization/krunvm/default.nix         | 83 -------------------
 pkgs/by-name/kr/krunvm/package.nix            | 83 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 83 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/krunvm/default.nix
 create mode 100644 pkgs/by-name/kr/krunvm/package.nix

diff --git a/pkgs/applications/virtualization/krunvm/default.nix b/pkgs/applications/virtualization/krunvm/default.nix
deleted file mode 100644
index 0f7085e8913a..000000000000
--- a/pkgs/applications/virtualization/krunvm/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  asciidoctor,
-  buildah,
-  buildah-unwrapped,
-  cargo,
-  libiconv,
-  libkrun,
-  makeWrapper,
-  rustc,
-  sigtool,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "krunvm";
-  version = "0.2.6";
-
-  src = fetchFromGitHub {
-    owner = "libkrun";
-    repo = "krunvm";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-peOaPivQKOwioh5skPNFiA3ptHv9pSsnjpy43cms8O8=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) src;
-    hash = "sha256-MRcQ0Vnd3PJqE2q981JpXPjwMUKT4t+RcOvzWptK7PQ=";
-  };
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  nativeBuildInputs = [
-    rustPlatform.cargoSetupHook
-    cargo
-    rustc
-    asciidoctor
-    makeWrapper
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ sigtool ];
-
-  buildInputs = [
-    libkrun
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
-  ];
-
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
-
-  postPatch = ''
-    # do not pollute etc
-    substituteInPlace src/utils.rs \
-      --replace-fail "etc/containers" "share/krunvm/containers"
-  '';
-
-  postInstall = ''
-    mkdir -p $out/share/krunvm/containers
-    install -D -m755 ${buildah-unwrapped.src}/tests/registries.conf $out/share/krunvm/containers/registries.conf
-    install -D -m755 ${buildah-unwrapped.src}/tests/policy.json $out/share/krunvm/containers/policy.json
-  '';
-
-  # It attaches entitlements with codesign and strip removes those,
-  # voiding the entitlements and making it non-operational.
-  dontStrip = stdenv.hostPlatform.isDarwin;
-
-  postFixup = ''
-    wrapProgram $out/bin/krunvm \
-      --prefix PATH : ${lib.makeBinPath [ buildah ]}
-  '';
-
-  meta = {
-    description = "CLI-based utility for creating microVMs from OCI images";
-    homepage = "https://github.com/libkrun/krunvm";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ nickcao ];
-    platforms = libkrun.meta.platforms;
-    mainProgram = "krunvm";
-  };
-})
diff --git a/pkgs/by-name/kr/krunvm/package.nix b/pkgs/by-name/kr/krunvm/package.nix
new file mode 100644
index 000000000000..70b8dd4114f0
--- /dev/null
+++ b/pkgs/by-name/kr/krunvm/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  asciidoctor,
+  buildah,
+  buildah-unwrapped,
+  cargo,
+  darwin,
+  libiconv,
+  libkrun,
+  makeWrapper,
+  rustc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "krunvm";
+  version = "0.2.6";
+
+  src = fetchFromGitHub {
+    owner = "libkrun";
+    repo = "krunvm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-peOaPivQKOwioh5skPNFiA3ptHv9pSsnjpy43cms8O8=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src;
+    hash = "sha256-MRcQ0Vnd3PJqE2q981JpXPjwMUKT4t+RcOvzWptK7PQ=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+    asciidoctor
+    makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.sigtool ];
+
+  buildInputs = [
+    libkrun
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libiconv
+  ];
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  postPatch = ''
+    # do not pollute etc
+    substituteInPlace src/utils.rs \
+      --replace-fail "etc/containers" "share/krunvm/containers"
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/krunvm/containers
+    install -D -m755 ${buildah-unwrapped.src}/tests/registries.conf $out/share/krunvm/containers/registries.conf
+    install -D -m755 ${buildah-unwrapped.src}/tests/policy.json $out/share/krunvm/containers/policy.json
+  '';
+
+  # It attaches entitlements with codesign and strip removes those,
+  # voiding the entitlements and making it non-operational.
+  dontStrip = stdenv.hostPlatform.isDarwin;
+
+  postFixup = ''
+    wrapProgram $out/bin/krunvm \
+      --prefix PATH : ${lib.makeBinPath [ buildah ]}
+  '';
+
+  meta = {
+    description = "CLI-based utility for creating microVMs from OCI images";
+    homepage = "https://github.com/libkrun/krunvm";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nickcao ];
+    platforms = libkrun.meta.platforms;
+    mainProgram = "krunvm";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6ba3eba8821e..53fb8e7fea33 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2478,10 +2478,6 @@ with pkgs;
 
   keybase-gui = callPackage ../tools/security/keybase/gui.nix { };
 
-  krunvm = callPackage ../applications/virtualization/krunvm {
-    inherit (darwin) sigtool;
-  };
-
   limine-full = limine.override { enableAll = true; };
 
   logstash7 = callPackage ../tools/misc/logstash/7.x.nix {
