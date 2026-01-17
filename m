From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bpf2go: init at 0.20.0
Date: Sat, 17 Jan 2026 20:29:38 +0000
Message-ID: <481141.patch.319e0fb14093@nixpkgs.nixlore.dev>
In-Reply-To: <481141@nixpkgs.nixlore.dev>
References: <481141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481141/commits/319e0fb140938dcb70466a56c197e991a264fddb
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bpf2go is a code generator tool from cilium/ebpf that compiles eBPF C
programs and generates Go bindings for them. It's commonly used by Go
projects that need to embed eBPF programs.

https://github.com/cilium/ebpf
---
 pkgs/by-name/bp/bpf2go/package.nix | 59 ++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/bp/bpf2go/package.nix

diff --git a/pkgs/by-name/bp/bpf2go/package.nix b/pkgs/by-name/bp/bpf2go/package.nix
new file mode 100644
index 000000000000..0d67453ff004
--- /dev/null
+++ b/pkgs/by-name/bp/bpf2go/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  clang,
+  llvmPackages,
+}:
+
+buildGoModule rec {
+  pname = "bpf2go";
+  version = "0.20.0";
+
+  src = fetchFromGitHub {
+    owner = "cilium";
+    repo = "ebpf";
+    rev = "v${version}";
+    hash = "sha256-rb2fkVF5/fQLzil+Ns8VeeC785kFWLWrDt92VNcMWk0=";
+  };
+
+  vendorHash = "sha256-PEkr+uL/hO2fKYGt+IgRghWFH75mv54uyhi0D3JPhAc=";
+
+  subPackages = [ "cmd/bpf2go" ];
+
+  # Tests require clang and llvm-strip; run via passthru.tests instead
+  doCheck = false;
+
+  passthru.tests.bpf2go = buildGoModule {
+    pname = "bpf2go-tests";
+    inherit version src vendorHash;
+
+    subPackages = [ "cmd/bpf2go" ];
+
+    nativeCheckInputs = [
+      clang
+      llvmPackages.bintools
+    ];
+
+    # eBPF targets don't support -fzero-call-used-regs
+    hardeningDisable = [ "zerocallusedregs" ];
+
+    doCheck = true;
+
+    # TestRun cross-compiles for multiple architectures and needs network access
+    checkFlags = [ "-skip=^TestRun$" ];
+
+    # Don't install anything, just run tests
+    installPhase = "touch $out";
+  };
+
+  meta = {
+    description = "Generate Go bindings for eBPF programs";
+    homepage = "https://github.com/cilium/ebpf";
+    changelog = "https://github.com/cilium/ebpf/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "bpf2go";
+    platforms = lib.platforms.linux;
+  };
+}
