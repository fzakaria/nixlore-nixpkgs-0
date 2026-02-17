From: "Evan Hatch" <evan@evanhatch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greptimedb, octelium, openspec, otel-ebpf-profiler: init at various versions
Date: Tue, 17 Feb 2026 23:45:12 +0000
Message-ID: <491548.patch.b1148ee17623@nixpkgs.nixlore.dev>
In-Reply-To: <491548@nixpkgs.nixlore.dev>
References: <491548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491548/commits/b1148ee17623e11ef828c7ba68b53bf2f2ff2606
X-GitHub-Login: evanlhatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- greptimedb: init at 1.0.0-rc.1
- octelium: init at 0.27.0
- openspec: init at 1.1.1
- otel-ebpf-profiler: init at 0.0.202606
---
 maintainers/maintainer-list.nix               |  5 ++
 pkgs/by-name/gr/greptimedb/package.nix        | 49 +++++++++++++
 pkgs/by-name/oc/octelium/package.nix          | 71 +++++++++++++++++++
 pkgs/by-name/op/openspec/package.nix          | 57 +++++++++++++++
 .../by-name/ot/otel-ebpf-profiler/package.nix | 56 +++++++++++++++
 5 files changed, 238 insertions(+)
 create mode 100644 pkgs/by-name/gr/greptimedb/package.nix
 create mode 100644 pkgs/by-name/oc/octelium/package.nix
 create mode 100644 pkgs/by-name/op/openspec/package.nix
 create mode 100644 pkgs/by-name/ot/otel-ebpf-profiler/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 78d533137616..c525a62fad6b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7513,6 +7513,11 @@
     githubId = 1847524;
     name = "Evan Stoll";
   };
+  evanlhatch = {
+    github = "evanlhatch";
+    githubId = 44220750;
+    name = "Evan Hatch";
+  };
   evanrichter = {
     email = "evanjrichter@gmail.com";
     github = "evanrichter";
diff --git a/pkgs/by-name/gr/greptimedb/package.nix b/pkgs/by-name/gr/greptimedb/package.nix
new file mode 100644
index 000000000000..7fa2b1c60031
--- /dev/null
+++ b/pkgs/by-name/gr/greptimedb/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  openssl,
+  zlib,
+  zstd,
+  ...
+}:
+stdenv.mkDerivation rec {
+  pname = "greptimedb";
+  version = "1.0.0-rc.1";
+
+  src = fetchurl {
+    url = "https://github.com/GreptimeTeam/greptimedb/releases/download/v${version}/greptime-linux-amd64-v${version}.tar.gz";
+    hash = "sha256-xitwxtDeWe/xSlOKVZPKaSe5hKTiFavjiyjFCwVvdTE=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    openssl
+    zlib
+    zstd
+    stdenv.cc.cc.lib
+  ];
+
+  sourceRoot = "greptime-linux-amd64-v${version}";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install -m755 greptime $out/bin/greptime
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Cloud-native, unified observability database for metrics, logs and traces";
+    homepage = "https://greptime.com";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    mainProgram = "greptime";
+  };
+}
diff --git a/pkgs/by-name/oc/octelium/package.nix b/pkgs/by-name/oc/octelium/package.nix
new file mode 100644
index 000000000000..eaa70757c1f0
--- /dev/null
+++ b/pkgs/by-name/oc/octelium/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+let
+  pname = "octelium";
+  version = "0.27.0";
+in
+buildGoModule {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "octelium";
+    repo = "octelium";
+    tag = "v${version}";
+    hash = "sha256-O2jgGKuE5Y0WcsreZrgTNkWw94CEK9EfOrND7pwjqBw=";
+  };
+
+  # Use proxyVendor for Go workspace support
+  proxyVendor = true;
+
+  vendorHash = "sha256-7CmpyH8I20AgUeRk8q1Z1HR43I0BTWgQEefDzZ6hgzk=";
+
+  # Build all three CLI tools
+  subPackages = [
+    "client/octelium"
+    "client/octeliumctl"
+    "client/octops"
+  ];
+
+  # Set ldflags to match the Makefile build flags
+  ldflags =
+    let
+      ldflags_path = "github.com/octelium/octelium/pkg/utils/ldflags";
+    in
+    [
+      "-X ${ldflags_path}.GitCommit=${version}"
+      "-X ${ldflags_path}.GitTag=v${version}"
+      "-X ${ldflags_path}.GitBranch=main"
+      "-X ${ldflags_path}.SemVer=v${version}"
+      "-X ${ldflags_path}.ImageRegistry=ghcr.io"
+      "-X ${ldflags_path}.ImageRegistryPrefix=octelium"
+    ];
+
+  meta = {
+    description = "Next-gen FOSS self-hosted unified zero trust secure access platform";
+    longDescription = ''
+      Octelium is a free and open source, self-hosted, unified zero trust secure
+      access platform that can operate as a modern zero-config remote access VPN,
+      a comprehensive Zero Trust Network Access (ZTNA)/BeyondCorp platform, an
+      ngrok/Cloudflare Tunnel alternative, an API gateway, an AI/LLM gateway, a
+      scalable infrastructure for MCP gateways and A2A architectures/meshes, a
+      PaaS-like platform, and a homelab infrastructure.
+
+      This package includes three CLI tools:
+      - octelium: Used by all Users to connect to the Cluster and access its Services
+      - octeliumctl: Used by Cluster managers to manage the Cluster's resources
+      - octops: Used to install, upgrade and uninstall Clusters
+    '';
+    homepage = "https://github.com/octelium/octelium";
+    changelog = "https://github.com/octelium/octelium/releases/tag/v${version}";
+    license = with lib.licenses; [
+      asl20 # Client components
+      agpl3Only # Cluster components (not built here)
+    ];
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+    mainProgram = "octelium";
+  };
+}
diff --git a/pkgs/by-name/op/openspec/package.nix b/pkgs/by-name/op/openspec/package.nix
new file mode 100644
index 000000000000..695a977a7049
--- /dev/null
+++ b/pkgs/by-name/op/openspec/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nodejs_20,
+  pnpm_9,
+  npmHooks,
+  pnpmConfigHook,
+  fetchPnpmDeps,
+}:
+let
+  pname = "openspec";
+  version = "1.1.1";
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "Fission-AI";
+    repo = "OpenSpec";
+    rev = "v${version}";
+    hash = "sha256-XdE8WGXdBm9FQKZJIJtnPCqpD20ontpINlfmqFmts3U=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_9;
+    hash = "sha256-9s2kdvd7svK4hofnD66HkDc86WTQeayfF5y7L2dmjNg=";
+    fetcherVersion = 3;
+  };
+
+  nativeBuildInputs = [
+    nodejs_20
+    npmHooks.npmInstallHook
+    pnpmConfigHook
+    pnpm_9
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm run build
+
+    runHook postBuild
+  '';
+
+  dontNpmPrune = true;
+
+  meta = {
+    description = "AI-native system for spec-driven development";
+    homepage = "https://github.com/Fission-AI/OpenSpec";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    mainProgram = "openspec";
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/ot/otel-ebpf-profiler/package.nix b/pkgs/by-name/ot/otel-ebpf-profiler/package.nix
new file mode 100644
index 000000000000..71477bb2ca97
--- /dev/null
+++ b/pkgs/by-name/ot/otel-ebpf-profiler/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  libbpf,
+  elfutils,
+  zlib,
+  pkg-config,
+  llvmPackages,
+}:
+buildGoModule (finalAttrs: {
+  pname = "otel-ebpf-profiler";
+  version = "0.0.202606";
+
+  src = fetchFromGitHub {
+    owner = "open-telemetry";
+    repo = "opentelemetry-ebpf-profiler";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-G3mbz0DJhTOJ2EyPwu8jfoLTeAKrBxNtzgySfW7zTbU=";
+    fetchSubmodules = true;
+  };
+
+  vendorHash = "sha256-FsmprnK+RFdfUsUYwCRYwFnGqep+DVTUsQ92+44UV4Q=";
+
+  subPackages = [ "." ];
+
+  nativeBuildInputs = [
+    pkg-config
+    llvmPackages.clang
+  ];
+
+  buildInputs = [
+    libbpf
+    elfutils
+    zlib
+  ];
+
+  env = {
+    CGO_ENABLED = "1";
+    CC = "clang";
+  };
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Continuous profiling for OpenTelemetry using eBPF";
+    homepage = "https://github.com/open-telemetry/opentelemetry-ebpf-profiler";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ evanlhatch ];
+    mainProgram = "ebpf-profiler";
+    platforms = lib.platforms.linux;
+  };
+})
