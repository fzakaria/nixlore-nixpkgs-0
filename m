From: "nathanscully" <nathan@adora.so>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nail-parquet: init at 1.6.5
Date: Mon, 06 Oct 2025 09:38:59 +0000
Message-ID: <449066.patch.daf134463735@nixpkgs.nixlore.dev>
In-Reply-To: <449066@nixpkgs.nixlore.dev>
References: <449066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449066/commits/daf1344637353d1157445824bd13561f5943f781
X-GitHub-Login: nathanscully
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nail-parquet/package.nix | 47 ++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/na/nail-parquet/package.nix

diff --git a/pkgs/by-name/na/nail-parquet/package.nix b/pkgs/by-name/na/nail-parquet/package.nix
new file mode 100644
index 000000000000..c0e2a035c5e0
--- /dev/null
+++ b/pkgs/by-name/na/nail-parquet/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  testers,
+  nail-parquet,
+  stdenv,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nail-parquet";
+  version = "1.6.5";
+
+  src = fetchFromGitHub {
+    owner = "Vitruves";
+    repo = "nail-parquet";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CPiOeaESerQj+nV0hQIGv06/MFP8s7p9olpmhnWpAAg=";
+  };
+
+  cargoHash = "sha256-x4BJZcQkisw9hA/TBzSSdkxh7oUNL0OD3H/v67otYj8=";
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    openssl
+  ];
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = nail-parquet;
+      command = "nail --version";
+    };
+  };
+
+  meta = {
+    description = "High-performance command-line utility for working with Parquet files";
+    homepage = "https://github.com/Vitruves/nail-parquet";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nathanscully ];
+    mainProgram = "nail";
+  };
+})
