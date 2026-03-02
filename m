From: "anddani" <andredanielsson93@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] magi: init at 0.1.0
Date: Mon, 02 Mar 2026 23:56:03 +0000
Message-ID: <496017.patch.4e6169572019@nixpkgs.nixlore.dev>
In-Reply-To: <496017@nixpkgs.nixlore.dev>
References: <496017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496017/commits/4e6169572019f532eda2b249a9fc52039f3bd932
X-GitHub-Login: anddani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magi/package.nix | 40 ++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ma/magi/package.nix

diff --git a/pkgs/by-name/ma/magi/package.nix b/pkgs/by-name/ma/magi/package.nix
new file mode 100644
index 000000000000..8f893acd1d83
--- /dev/null
+++ b/pkgs/by-name/ma/magi/package.nix
@@ -0,0 +1,40 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libgit2,
+  openssl,
+  lib,
+  zlib,
+  git,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "magi";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "anddani";
+    repo = "magi";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-3hJL2ewKEH5w5G4FOvXKjo9jXGQW3rQ14cEBE9+Rtzs=";
+  };
+
+  cargoHash = "sha256-vuLXA0W5MP9hylCb6nhml6EdC8WoFhjDQHJE18F+Mfo=";
+
+  nativeBuildInputs = [ pkg-config ];
+  nativeCheckInputs = [ git ];
+  buildInputs = [
+    libgit2
+    openssl
+    zlib
+  ];
+
+  meta = {
+    description = "A keyboard-driven Git TUI based on Magit";
+    homepage = "https://github.com/anddani/magi";
+    changelog = "https://github.com/anddani/magi/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anddani ];
+    mainProgram = "magi";
+  };
+})
