From: "Evan Hatch" <evan@evanhatch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otel-ebpf-profiler: init at 0.0.202606
Date: Tue, 17 Feb 2026 23:48:23 +0000
Message-ID: <491551.patch.7063c036ef0b@nixpkgs.nixlore.dev>
In-Reply-To: <491551@nixpkgs.nixlore.dev>
References: <491551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491551/commits/7063c036ef0ba21d5331cf19f57f696346d0c3c7
X-GitHub-Login: evanlhatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++
 .../by-name/ot/otel-ebpf-profiler/package.nix | 56 +++++++++++++++++++
 2 files changed, 61 insertions(+)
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
