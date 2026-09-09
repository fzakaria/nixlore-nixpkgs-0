From: "Christoph Jabs" <christoph.jabs@helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gungraun-runner: init at 0.20.0
Date: Wed, 09 Sep 2026 11:11:19 +0000
Message-ID: <561565.patch.b29f9414bded@nixpkgs.nixlore.dev>
In-Reply-To: <561565@nixpkgs.nixlore.dev>
References: <561565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561565/commits/b29f9414bdede5c272bbd543e74d5cd4f9eb8ce4
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gungraun-runner/package.nix | 43 +++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/gu/gungraun-runner/package.nix

diff --git a/pkgs/by-name/gu/gungraun-runner/package.nix b/pkgs/by-name/gu/gungraun-runner/package.nix
new file mode 100644
index 000000000000..6ca46a00378b
--- /dev/null
+++ b/pkgs/by-name/gu/gungraun-runner/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  coreutils,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gungraun-runner";
+  version = "0.20.0";
+
+  src = fetchFromGitHub {
+    owner = "gungraun";
+    repo = "gungraun";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sjHAcdBONdMpbpZkgFPeFfE6H46Jr9uPtWVegAPH3BA=";
+  };
+
+  cargoHash = "sha256-+7z3VSBR0o5B5pg/hbVDqaR1/higLPsxfHGygHG6eXg=";
+
+  buildAndTestSubdir = "crates/gungraun-runner";
+
+  postPatch = ''
+    substituteInPlace crates/gungraun-runner/src/runner/args.rs \
+      --replace-fail "/bin/cat" "${lib.getExe' coreutils "cat"}"
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "High-precision, one-shot and consistent benchmarking framework/harness for Rust. All Valgrind tools at your fingertips.";
+    mainProgram = "gungraun-runner";
+    homepage = "https://gungraun.github.io/gungraun/latest/html/index.html";
+    changelog = "https://github.com/gungraun/gungraun/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.OR (
+      with lib.licenses;
+      [
+        mit
+        asl20
+      ]
+    );
+    maintainers = with lib.maintainers; [ chrjabs ];
+  };
+})
