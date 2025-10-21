From: "Philip John Basile" <PBasile@Basilecom.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vecstore: init at 0.1.0-unstable-2026-09-01
Date: Tue, 21 Oct 2025 04:28:54 +0000
Message-ID: <454087.patch.d3a89ecd8ef7@nixpkgs.nixlore.dev>
In-Reply-To: <454087@nixpkgs.nixlore.dev>
References: <454087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454087/commits/d3a89ecd8ef7a77c9a709da21050775bae6a8c0b
X-GitHub-Login: PhilipJohnBasile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Philip John Basile <PBasile@Basilecom.com>
---
 pkgs/by-name/ve/vecstore/package.nix | 51 ++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ve/vecstore/package.nix

diff --git a/pkgs/by-name/ve/vecstore/package.nix b/pkgs/by-name/ve/vecstore/package.nix
new file mode 100644
index 000000000000..f0364d955cce
--- /dev/null
+++ b/pkgs/by-name/ve/vecstore/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  protobuf,
+  unstableGitUpdater,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "vecstore";
+  version = "0.1.0-unstable-2026-09-01";
+
+  src = fetchFromGitHub {
+    owner = "PhilipJohnBasile";
+    repo = "vecstore";
+    rev = "1868a6273174f58856af25ba6c45eb057d3bbfd0";
+    hash = "sha256-sLhQjb3+7H7rgRoFNTRvTPtRaiDfJq8IqUbdwOu1g74=";
+  };
+
+  cargoHash = "sha256-zcqmVMC8xCftzDegDyJAu7xVeMjiZImBg7A3hXHMveU=";
+
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
+
+  buildFeatures = [ "server" ];
+
+  cargoBuildFlags = [
+    "--bin"
+    "vecstore-server"
+  ];
+
+  # VecStore's release profile uses panic=abort, while Rust's test harness
+  # requires unwind. Source tests run in the VecStore CI.
+  doCheck = false;
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Embeddable vector database with HNSW search and RAG tooling";
+    homepage = "https://github.com/PhilipJohnBasile/vecstore";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.philipjohnbasile ];
+    mainProgram = "vecstore-server";
+    platforms = lib.platforms.unix;
+  };
+})
