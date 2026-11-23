From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanoda-lib: init at 0.3.2
Date: Mon, 23 Nov 2026 20:32:30 +0000
Message-ID: <592248.patch.0584bb492d96@nixpkgs.nixlore.dev>
In-Reply-To: <592248@nixpkgs.nixlore.dev>
References: <592248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592248/commits/0584bb492d96c05c3dc4168cde3813e71e9495d9
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanoda-lib/package.nix | 42 ++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/na/nanoda-lib/package.nix

diff --git a/pkgs/by-name/na/nanoda-lib/package.nix b/pkgs/by-name/na/nanoda-lib/package.nix
new file mode 100644
index 000000000000..8f20e95711c8
--- /dev/null
+++ b/pkgs/by-name/na/nanoda-lib/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nanoda-lib";
+  version = "0.3.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ammkrn";
+    repo = "nanoda_lib";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YKoexQz/2Z+sxdNtJfNvkZRbLFff1SXaWRzTcrU9Oz4=";
+  };
+
+  cargoHash = "sha256-Low43L/Yd/OLjfE+9om1gztfrdFhZptjJJEZg92m3xg=";
+
+  checkFlags = [
+    # Error: "failed to open configuration file: Os { code: 2, kind: NotFound, message: \"No such file or directory\" }"
+    "--skip=tests::declar::aesop_goal_unsafe"
+    "--skip=tests::declar::mutual_def"
+    "--skip=tests::natlit::e_nat_tests"
+    "--skip=tests::pretty_printer::pp_prelude"
+    "--skip=tests::stringlit::string_lit_tests"
+    "--skip=tests::util::check_prelude"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Library implementing type inference/checking functionality based on the Lean theorem prover";
+    homepage = "https://github.com/ammkrn/nanoda_lib";
+    changelog = "https://github.com/ammkrn/nanoda_lib/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "nanoda_bin";
+  };
+})
