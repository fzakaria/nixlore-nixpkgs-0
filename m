From: "Mish Ushakov" <10400064+mishushakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python3Packages.pyqwest: init at 0.9.0
Date: Wed, 02 Sep 2026 23:15:42 +0000
Message-ID: <559318.patch.2871bd47a28c@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/2871bd47a28cc2c559a64673c03ce154b0a7f969
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A reqwest-based HTTP client for Python, required by connectrpc and the
E2B Python SDK.

reqwest' http3 feature does not compile without --cfg reqwest_unstable.
Upstream sets that under `[build]` in .cargo/config.toml, which cargo ignores
once cargoSetupHook has appended its own `[target.<host>]` rustflags. Retarget
it to `cfg(all())`, which cargo joins with the host section instead of
shadowing, so nixpkgs' rustflags survive too.

Assisted-by: Claude Code (Claude Opus 5)
---
 .../python-modules/pyqwest/default.nix        | 72 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyqwest/default.nix

diff --git a/pkgs/development/python-modules/pyqwest/default.nix b/pkgs/development/python-modules/pyqwest/default.nix
new file mode 100644
index 000000000000..c44d0a863ccd
--- /dev/null
+++ b/pkgs/development/python-modules/pyqwest/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  cmake,
+  rustPlatform,
+
+  # dependencies
+  opentelemetry-api,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyqwest";
+  version = "0.9.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "curioswitch";
+    repo = "pyqwest";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-K/zkPD7x3qKRPo7YJDWFrTLczaXvayKc8Zf/SQr2xL0=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-ztlUPsqEJz1WB2pXuoUyyhmUWY6MoWI/gErgg+6Fkcg=";
+  };
+
+  # reqwest' http3 feature refuses to compile without these cfgs, which upstream
+  # sets under `[build]`. Cargo ignores that section once cargoSetupHook has
+  # appended its own `[target.<host>]` rustflags, and setting RUSTFLAGS instead
+  # would shadow those. Flags from `cfg(...)` and `<triple>` sections are joined,
+  # so retargeting upstream's section keeps both sets.
+  postPatch = ''
+    substituteInPlace .cargo/config.toml \
+      --replace-fail '[build]' "[target.'cfg(all())']"
+  '';
+
+  nativeBuildInputs = [
+    # Only invoked by aws-lc-sys' build script; there is no top-level
+    # CMakeLists.txt to configure.
+    cmake
+    rustPlatform.bindgenHook
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  dependencies = [
+    opentelemetry-api
+  ];
+
+  pythonImportsCheck = [ "pyqwest" ];
+
+  # The test suite spins up local HTTP/1, HTTP/2 and HTTP/3 servers through
+  # `pyvoy`, which is not packaged in nixpkgs. Nothing it covers is
+  # nixpkgs-specific: the packaging risk here is that the Rust extension fails
+  # to build or load, which pythonImportsCheck catches.
+  doCheck = false;
+
+  meta = {
+    description = "Modern, high-performance HTTP client for Python built on reqwest";
+    homepage = "https://github.com/curioswitch/pyqwest";
+    changelog = "https://github.com/curioswitch/pyqwest/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mishushakov ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 55d05e8cca10..9e5987eb32d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15874,6 +15874,8 @@ self: super: with self; {
 
   pyqvrpro = callPackage ../development/python-modules/pyqvrpro { };
 
+  pyqwest = callPackage ../development/python-modules/pyqwest { };
+
   pyqwikswitch = callPackage ../development/python-modules/pyqwikswitch { };
 
   pyrabbit2 = callPackage ../development/python-modules/pyrabbit2 { };
