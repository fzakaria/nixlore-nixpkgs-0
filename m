From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ramparts: init at 0.8.10
Date: Wed, 30 Jul 2025 00:19:54 +0000
Message-ID: <429493.patch.b5ba37329fc8@nixpkgs.nixlore.dev>
In-Reply-To: <429493@nixpkgs.nixlore.dev>
References: <429493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429493/commits/b5ba37329fc89e5fd2d0f6c58e2f9b8f214117fe
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ramparts/package.nix | 62 ++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/ra/ramparts/package.nix

diff --git a/pkgs/by-name/ra/ramparts/package.nix b/pkgs/by-name/ra/ramparts/package.nix
new file mode 100644
index 000000000000..30e614ca97f0
--- /dev/null
+++ b/pkgs/by-name/ra/ramparts/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  curl,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ramparts";
+  version = "0.8.10";
+
+  src = fetchFromGitHub {
+    owner = "highflame-ai";
+    repo = "ramparts";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5Vmr4JxZFWooIiTIGRIxS93QOOHjsY8qxzm9t1XT5xQ=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Upstream stamps the release version into Cargo.toml only in its release workflow
+  postPatch = ''
+    sed -i 's|^version = ".*"|version = "${finalAttrs.version}"|' Cargo.toml
+  '';
+
+  cargoHash = "sha256-pkkDNR7FoGi62LUoTJ7hIHa9TAw22s5x8c+1phR8EdI=";
+
+  # Server tests probe the spawned server with curl
+  nativeCheckInputs = [ curl ];
+
+  # These tests race on the shared LLM_API_KEY environment variable
+  checkFlags = [ "--skip=integration_tests::tests::test_env" ];
+
+  __darwinAllowLocalNetworking = true;
+
+  # Install YARA rules where the binary looks for them relative to itself
+  postInstall = ''
+    mkdir -p $out/share/ramparts
+    cp -r rules $out/share/ramparts/
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Security scanner for Model Context Protocol (MCP) servers and AI agent skills";
+    longDescription = ''
+      Ramparts scans MCP servers and AI agent skills for indirect attack
+      vectors and security or configuration vulnerabilities.
+    '';
+    homepage = "https://github.com/highflame-ai/ramparts";
+    changelog = "https://github.com/highflame-ai/ramparts/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "ramparts";
+  };
+})
