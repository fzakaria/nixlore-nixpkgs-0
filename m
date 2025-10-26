From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustowl: init at 0.3.4
Date: Sun, 26 Oct 2025 14:51:06 +0000
Message-ID: <455891.patch.6d1a9ac13e84@nixpkgs.nixlore.dev>
In-Reply-To: <455891@nixpkgs.nixlore.dev>
References: <455891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455891/commits/6d1a9ac13e84c2e0b3b7e93ae482be14a5e34a45
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustowl/package.nix | 45 +++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ru/rustowl/package.nix

diff --git a/pkgs/by-name/ru/rustowl/package.nix b/pkgs/by-name/ru/rustowl/package.nix
new file mode 100644
index 000000000000..0f3e28f9d5d2
--- /dev/null
+++ b/pkgs/by-name/ru/rustowl/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rustowl";
+  version = "0.3.4";
+
+  src = fetchFromGitHub {
+    owner = "cordx56";
+    repo = "rustowl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pCeVLTiZk2Pv00AK2JlZ1kHrOX1V9iGNaJCdx7hIL+8=";
+  };
+
+  postPatch = ''
+    substituteInPlace lua/rustowl/config.lua \
+      --replace-fail \
+        "cmd = { 'rustowl' }," \
+        "cmd = { '${placeholder "out"}/bin/rustowl' }," \
+  '';
+
+  cargoHash = "sha256-Y8ZBwW2UKp0lVJm54vs9Ll9rEJcNqrEBE5pWH1nTjrM=";
+
+  env = {
+    RUSTUP_TOOLCHAIN = "stable";
+
+    # Bypass rust nightly features not being available on rust stable
+    RUSTC_BOOTSTRAP = 1;
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Visualize Ownership and Lifetimes in Rust";
+    homepage = "https://github.com/cordx56/rustowl";
+    changelog = "https://github.com/cordx56/rustowl/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "rustowl";
+  };
+})
