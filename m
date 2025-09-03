From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] semtools: init at 1.2.0
Date: Wed, 03 Sep 2025 10:52:45 +0000
Message-ID: <439804.patch.fcea3563e6d7@nixpkgs.nixlore.dev>
In-Reply-To: <439804@nixpkgs.nixlore.dev>
References: <439804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439804/commits/fcea3563e6d7f0cd60eebd698408c8c443e1fc53
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/semtools/package.nix | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/se/semtools/package.nix

diff --git a/pkgs/by-name/se/semtools/package.nix b/pkgs/by-name/se/semtools/package.nix
new file mode 100644
index 000000000000..01d6722dd0da
--- /dev/null
+++ b/pkgs/by-name/se/semtools/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  openssl,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "semtools";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "run-llama";
+    repo = "semtools";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wpOKEESM3uG9m/EqWnF2uXITbrwIhwe2MSA0FN7Fu+w=";
+  };
+
+  cargoHash = "sha256-irLhwlNnB3G63WUGV2wo+LQGQgNHYzu/vb/RM/G6Fdc=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  checkFlags = lib.optionals (stdenv.hostPlatform.system == "x86_64-darwin") [
+    # https://github.com/run-llama/semtools/issues/17
+    "--skip=tests::test_search_result_context_calculation"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Semantic search and document parsing tools for the command line";
+    homepage = "https://github.com/run-llama/semtools";
+    changelog = "https://github.com/run-llama/semtools/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.amadejkastelic ];
+  };
+})
