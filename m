From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gungraun-runner: init at 0.17.0
Date: Wed, 14 Jan 2026 18:36:44 +0000
Message-ID: <480112.patch.5914b56253ca@nixpkgs.nixlore.dev>
In-Reply-To: <480112@nixpkgs.nixlore.dev>
References: <480112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480112/commits/5914b56253ca771f37f097f1752d40a3ab9c2e05
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gungraun-runner/package.nix | 64 +++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/gu/gungraun-runner/package.nix

diff --git a/pkgs/by-name/gu/gungraun-runner/package.nix b/pkgs/by-name/gu/gungraun-runner/package.nix
new file mode 100644
index 000000000000..9e81b4466263
--- /dev/null
+++ b/pkgs/by-name/gu/gungraun-runner/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  valgrind-light,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gungraun-runner";
+  version = "0.17.0";
+
+  src = fetchFromGitHub {
+    owner = "gungraun";
+    repo = "gungraun";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8AuC5AqsiqXFomIEVPbRh1aYf/HQRg7oEVGiH6gdHFg=";
+  };
+
+  cargoHash = "sha256-ERBYOFMkd+jy6u/mpSCvm0GMOYPYRO6ZwH9iVhttJng=";
+
+  cargoBuildFlags = [
+    "--package"
+    "gungraun-runner"
+  ];
+
+  cargoTestFlags = [
+    "--package"
+    "gungraun-runner"
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    valgrind-light
+  ];
+
+  # Suppress warning about preferring GUNGRAUN_LOG over RUST_LOG
+  preCheck = ''
+    unset RUST_LOG
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/gungraun-runner \
+      --prefix PATH : ${lib.makeBinPath [ valgrind-light ]}
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Binary runner for Gungraun, a high-precision, one-shot and consistent benchmarking framework/harness for Rust";
+    homepage = "https://github.com/gungraun/gungraun";
+    changelog = "https://github.com/gungraun/gungraun/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ cathalmullan ];
+    mainProgram = "gungraun-runner";
+    platforms = valgrind-light.meta.platforms;
+  };
+})
