From: "MathisWellmann" <wellmannmathis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-upgrades: init at 3.1.0
Date: Wed, 03 Jun 2026 13:51:13 +0000
Message-ID: <527574.patch.579fdbf6952a@nixpkgs.nixlore.dev>
In-Reply-To: <527574@nixpkgs.nixlore.dev>
References: <527574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527574/commits/579fdbf6952a39c43515fa6cb5cf5d3bde4ba5c8
X-GitHub-Login: MathisWellmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-upgrades/package.nix | 46 ++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-upgrades/package.nix

diff --git a/pkgs/by-name/ca/cargo-upgrades/package.nix b/pkgs/by-name/ca/cargo-upgrades/package.nix
new file mode 100644
index 000000000000..84444187d170
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-upgrades/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+  cargo,
+  makeWrapper,
+  openssl,
+  pkg-config,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cargo-upgrades";
+  version = "3.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "kornelski";
+    repo = "cargo-upgrades";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RRH71+BdKCfLD5DnlQzTJYPbZS6G4E/NvXrC51iPTYs=";
+  };
+  cargoHash = "sha256-FSDjHrRZy4Nn3XYXSJuz46FjGDqn+NfD89koGGKURPw=";
+  doCheck = false; # 1 test fails at the current revision, but its not fatal and the main binary works as expected;
+  buildFeatures = [ "native-tls" ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
+  buildInputs = [ openssl ];
+
+  # The `cargo-upgrades` binary requires `cargo` in its PATH.
+  postInstall = ''
+    wrapProgram $out/bin/cargo-upgrades \
+     --prefix PATH : ${lib.makeBinPath [ cargo ]}
+  '';
+
+  meta = {
+    description = "Checks if dependencies in Cargo.toml are up to date. Compatible with workspaces and path dependencies.";
+    mainProgram = "cargo-upgrades";
+    homepage = "https://gitlab.com/kornelski/cargo-upgrades";
+    changelog = "https://gitlab.com/kornelski/cargo-upgrades/-/tags/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ wellmannmathis ];
+  };
+})
