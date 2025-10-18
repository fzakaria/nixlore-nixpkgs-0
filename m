From: "Alexis Williams" <alexis@typedr.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.meta-memcache-socket: init at 0.1.5
Date: Sat, 18 Oct 2025 00:55:33 +0000
Message-ID: <453090.patch.a23b29fe9787@nixpkgs.nixlore.dev>
In-Reply-To: <453090@nixpkgs.nixlore.dev>
References: <453090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453090/commits/a23b29fe97877eea6e3afa1c38aec0674469463a
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../meta-memcache-socket/default.nix          | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/meta-memcache-socket/default.nix

diff --git a/pkgs/development/python-modules/meta-memcache-socket/default.nix b/pkgs/development/python-modules/meta-memcache-socket/default.nix
new file mode 100644
index 000000000000..91f64b620da2
--- /dev/null
+++ b/pkgs/development/python-modules/meta-memcache-socket/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cargo,
+  rustPlatform,
+  rustc,
+}:
+
+buildPythonPackage rec {
+  pname = "meta-memcache-socket";
+  version = "0.1.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "RevenueCat";
+    repo = "meta-memcache-socket-py";
+    tag = version;
+    hash = "sha256-uPcuzi3fCC8XNJP43ObcSCn5vSgG0V0fx7cDSfQZIQg=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-CjzpZGwHbCmIxtVIvpYxzXiRwd2Nr66lXbn2vEI1BgI=";
+  };
+
+  nativeBuildInputs = [
+    cargo
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    rustc
+  ];
+
+  pythonImportsCheck = [
+    "meta_memcache_socket"
+  ];
+
+  meta = {
+    description = "Helpers for meta-memcache-py, implemented in rust for improved performance";
+    homepage = "https://github.com/RevenueCat/meta-memcache-socket-py";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ typedrat ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f8d7e894227f..62c3c297d03d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9278,6 +9278,8 @@ self: super: with self; {
 
   messagebird = callPackage ../development/python-modules/messagebird { };
 
+  meta-memcache-socket = callPackage ../development/python-modules/meta-memcache-socket { };
+
   metaflow = callPackage ../development/python-modules/metaflow { };
 
   metakernel = callPackage ../development/python-modules/metakernel { };
