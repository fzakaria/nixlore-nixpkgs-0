From: "stefan" <stefan.r.boca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] topcoat-cli: init at 0.6.2
Date: Wed, 19 Aug 2026 02:31:02 +0000
Message-ID: <554154.patch.60904ac91e35@nixpkgs.nixlore.dev>
In-Reply-To: <554154@nixpkgs.nixlore.dev>
References: <554154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554154/commits/60904ac91e35640d57e97475a935dab565fb4742
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/topcoat-cli/package.nix | 38 +++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/to/topcoat-cli/package.nix

diff --git a/pkgs/by-name/to/topcoat-cli/package.nix b/pkgs/by-name/to/topcoat-cli/package.nix
new file mode 100644
index 000000000000..2544f2acee90
--- /dev/null
+++ b/pkgs/by-name/to/topcoat-cli/package.nix
@@ -0,0 +1,38 @@
+{
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "topcoat-cli";
+  version = "0.6.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tokio-rs";
+    repo = "topcoat";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gslnny08zjnKN+2DDXoXWYqihwrgUvV9wRaZrAUF5l4=";
+  };
+
+  cargoHash = "sha256-g11IsGMUcIzF+CC5sjIbX1pRpjmZCLynblaPWNvlelM=";
+
+  cargoBuildFlags = [
+    "-p"
+    "topcoat-cli"
+  ];
+  cargoTestFlags = [
+    "-p"
+    "topcoat-cli"
+  ];
+
+  meta = {
+    description = "CLI for Topcoat, a modular, batteries-included Rust web framework for server-rendered apps";
+    homepage = "https://github.com/tokio-rs/topcoat";
+    changelog = "https://github.com/tokio-rs/topcoat/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "topcoat";
+    maintainers = with lib.maintainers; [ stefanboca ];
+  };
+})
