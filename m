From: "Quinn Heyman" <quinn@emo.gay>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] safe-chain: init at 1.5.25
Date: Mon, 12 Oct 2026 10:59:56 +0000
Message-ID: <573150.patch.ef9a1669a189@nixpkgs.nixlore.dev>
In-Reply-To: <573150@nixpkgs.nixlore.dev>
References: <573150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573150/commits/ef9a1669a18900e6688a0dbff51dfeee009eeb6e
X-GitHub-Login: quinnputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/safe-chain/package.nix | 39 ++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/sa/safe-chain/package.nix

diff --git a/pkgs/by-name/sa/safe-chain/package.nix b/pkgs/by-name/sa/safe-chain/package.nix
new file mode 100644
index 000000000000..3b90184bd00e
--- /dev/null
+++ b/pkgs/by-name/sa/safe-chain/package.nix
@@ -0,0 +1,39 @@
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  lib,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "safe-chain";
+  version = "1.5.25";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "AikidoSec";
+    repo = "safe-chain";
+    tag = finalAttrs.version;
+    hash = "sha256-bWSNimc6DERPoHzS7Fr22R2eHhJyEWNo7a95a/qwLVE=";
+  };
+
+  postPatch = ''
+    substituteInPlace "packages/safe-chain/package.json" --replace-fail "\"version\": \"1.0.0\"" "\"version\": \"${finalAttrs.version}\""
+  '';
+
+  dontNpmBuild = true;
+  npmDepsHash = "sha256-LjuQ31NYepEZBS8PNSEDmRpNMSB+gYM/DbZHDjCBw3s=";
+  npmWorkspace = "packages/safe-chain";
+
+  postInstall = ''
+    cp -r "packages" "$out/lib/node_modules/aikido-safe-chain-workspace"
+    rm -rf "$out/lib/node_modules/aikido-safe-chain-workspace/node_modules/@aikidosec/safe-chain-e2e-tests"
+  '';
+
+  meta = {
+    description = "Protect against malicious code installed via npm, yarn, pnpm, npx, pnpx, pip, uv and poetry with Aikido Safe Chain. Free to use, no tokens required.";
+    homepage = "https://github.com/AikidoSec/safe-chain";
+    mainProgram = "safe-chain";
+    maintainers = [ lib.maintainers.quinnputer ];
+    license = lib.licenses.agpl3Plus;
+  };
+})
