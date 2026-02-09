From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octorus: init at 0.3.1
Date: Mon, 09 Feb 2026 09:54:21 +0000
Message-ID: <488674.patch.3bada10c23a2@nixpkgs.nixlore.dev>
In-Reply-To: <488674@nixpkgs.nixlore.dev>
References: <488674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488674/commits/3bada10c23a253fc056e5ddd277efa3e29f28d32
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/oc/octorus/package.nix | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/oc/octorus/package.nix

diff --git a/pkgs/by-name/oc/octorus/package.nix b/pkgs/by-name/oc/octorus/package.nix
new file mode 100644
index 000000000000..d4b221ecabae
--- /dev/null
+++ b/pkgs/by-name/oc/octorus/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  installShellFiles,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "octorus";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "ushironoko";
+    repo = "octorus";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-20HVES8XgZEgKIijTzo9rV5IRfhyZlY1noX6yHSUf8g=";
+  };
+
+  cargoHash = "sha256-4HHl3SIXqfWOeKFmGqXLTC9veglMAFo1MLJIR/BYr0M=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  meta = {
+    description = "TUI PR review tool for GitHub";
+    homepage = "https://github.com/ushironoko/octorus";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      matthiasbeyer
+    ];
+    mainProgram = "octorus";
+  };
+})
