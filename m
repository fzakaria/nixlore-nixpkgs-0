From: "William Phetsinorath" <william.phetsinorath@shikanime.studio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prettier-plugin-astro: init at 0.14.1
Date: Fri, 09 Jan 2026 14:52:38 +0000
Message-ID: <478434.patch.03290a276a97@nixpkgs.nixlore.dev>
In-Reply-To: <478434@nixpkgs.nixlore.dev>
References: <478434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478434/commits/03290a276a971085a6d652e2a4af8df322c079ec
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: William Phetsinorath <william.phetsinorath@shikanime.studio>
Change-Id: I0c49b829d11d79181ab3042c973208916a6a6964
Co-authored-by: İlkecan Bozdoğan <ilkecan@venesis.com.tr>
---
 .../pr/prettier-plugin-astro/package.nix      | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/pr/prettier-plugin-astro/package.nix

diff --git a/pkgs/by-name/pr/prettier-plugin-astro/package.nix b/pkgs/by-name/pr/prettier-plugin-astro/package.nix
new file mode 100644
index 000000000000..82ab01233615
--- /dev/null
+++ b/pkgs/by-name/pr/prettier-plugin-astro/package.nix
@@ -0,0 +1,63 @@
+{
+  fetchFromGitHub,
+  lib,
+  nodejs,
+  fetchPnpmDeps,
+  pnpm_9,
+  pnpmConfigHook,
+  stdenv,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "prettier-plugin-astro";
+  version = "0.14.1";
+
+  src = fetchFromGitHub {
+    owner = "withastro";
+    repo = "prettier-plugin-astro";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-XGPz4D2UKOonet0tX3up5mCxw3/69XYPScxb9l7nzpE=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpm_9
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 2;
+    hash = finalAttrs.pnpmDepsHash;
+  };
+
+  pnpmDepsHash = "sha256-K7pIWLkIIbUKDIcysfEtcf/eVMX9ZgyFHdqcuycHCNE=";
+
+  passthru.update-script = nix-update-script { };
+
+  buildPhase = ''
+    runHook preBuild
+    pnpm build
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib/node_modules/prettier-plugin-astro/dist
+    cp -r dist/* $out/lib/node_modules/prettier-plugin-astro/dist
+    cp -r node_modules $out/lib/node_modules/prettier-plugin-astro/node_modules
+    cp package.json $out/lib/node_modules/prettier-plugin-astro/package.json
+    cp README.md $out/lib/node_modules/prettier-plugin-astro/README.md
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Prettier plugin for Astro";
+    homepage = "https://github.com/withastro/prettier-plugin-astro";
+    changelog = "https://github.com/withastro/prettier-plugin-astro/releases/tag/v${finalAttrs.version}";
+    license = licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with maintainers; [ shikanime ];
+  };
+})
