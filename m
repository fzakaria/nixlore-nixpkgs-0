From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prettier-plugin-tailwindcss: init at 0.8.1
Date: Wed, 22 Jul 2026 13:46:04 +0000
Message-ID: <544562.patch.7535dbcd10ea@nixpkgs.nixlore.dev>
In-Reply-To: <544562@nixpkgs.nixlore.dev>
References: <544562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544562/commits/7535dbcd10ea4a55769e8a42a02d48fea6a5743b
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prettier-plugin-tailwindcss/package.nix   | 76 +++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/pr/prettier-plugin-tailwindcss/package.nix

diff --git a/pkgs/by-name/pr/prettier-plugin-tailwindcss/package.nix b/pkgs/by-name/pr/prettier-plugin-tailwindcss/package.nix
new file mode 100644
index 000000000000..315cb6ba3612
--- /dev/null
+++ b/pkgs/by-name/pr/prettier-plugin-tailwindcss/package.nix
@@ -0,0 +1,76 @@
+{
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  lib,
+  nix-update-script,
+  nodejs,
+  pnpmConfigHook,
+  pnpm_11,
+  stdenv,
+}:
+
+let
+  pnpm = pnpm_11;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "prettier-plugin-tailwindcss";
+  version = "0.8.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "tailwindlabs";
+    repo = "prettier-plugin-tailwindcss";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mqK3R1+VJ8PqKhkltZnQpTAn8mbQC4VfptoaqmxqobM=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm
+    pnpmConfigHook
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-ZhtyQsEnIoA9SpyD+oaXFzGSDAfufWnwiL7C8ImLZ7E=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    NODE_ENV=production pnpm run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/node_modules/prettier-plugin-tailwindcss
+
+    # Required for `pnpm deploy` to work without the `--legacy` flag
+    pnpm config set --location=project inject-workspace-packages true
+
+    pnpm --filter=prettier-plugin-tailwindcss --prod \
+      deploy $out/lib/node_modules/prettier-plugin-tailwindcss/
+
+    # Workaround for "Cannot find package 'prettier' imported from ..."
+    cp -rL node_modules/prettier $out/lib/node_modules/prettier-plugin-tailwindcss/node_modules/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Formatter plugin for Tailwind CSS";
+    homepage = "https://github.com/tailwindlabs/prettier-plugin-tailwindcss";
+    changelog = "https://github.com/tailwindlabs/prettier-plugin-tailwindcss/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ starryreverie ];
+  };
+})
