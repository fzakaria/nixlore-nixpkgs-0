From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onion-lang: init at 0.2.7
Date: Thu, 07 Aug 2025 06:26:38 +0000
Message-ID: <431664.patch.12e6097e05e6@nixpkgs.nixlore.dev>
In-Reply-To: <431664@nixpkgs.nixlore.dev>
References: <431664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431664/commits/12e6097e05e67aa3adb41365455314cec9f78fb6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onion-lang/package.nix | 61 ++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/on/onion-lang/package.nix

diff --git a/pkgs/by-name/on/onion-lang/package.nix b/pkgs/by-name/on/onion-lang/package.nix
new file mode 100644
index 000000000000..e73f5d57647a
--- /dev/null
+++ b/pkgs/by-name/on/onion-lang/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libffi,
+  openssl,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "onion-lang";
+  version = "0.2.7";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sjrsjz";
+    repo = "onion-lang";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FrDDD6eGdMPxobiL3Mb3ZwRDBqxb7ZSkT1NNoioxvas=";
+  };
+
+  cargoHash = "sha256-gRjqoaiXm30J1vsOr6mqwLiqufsJ9DklhEz2BEk6VGg=";
+
+  # Link against libffi from Nixpkgs, since the bundled copy fails to build on aarch64-darwin
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail 'libffi = "3.2"' 'libffi = { version = "3.2", features = [ "system" ] }'
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libffi
+    openssl
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Functional programming language";
+    longDescription = ''
+      A modern, functional programming language featuring an
+      expressive syntax, a powerful layered concurrency model, and a
+      strong emphasis on safety and developer productivity.
+
+      The name Onion is inspired by its core design philosophy: a
+      layered execution model that provides natural state isolation
+      and abstraction, much like the layers of an onion.
+    '';
+    homepage = "https://github.com/sjrsjz/onion-lang";
+    changelog = "https://github.com/sjrsjz/onion-lang/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "onion";
+  };
+})
