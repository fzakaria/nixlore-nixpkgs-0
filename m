From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcporter: init at 0.7.3
Date: Sat, 28 Mar 2026 12:34:13 +0000
Message-ID: <504356.patch.0af61b229538@nixpkgs.nixlore.dev>
In-Reply-To: <504356@nixpkgs.nixlore.dev>
References: <504356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504356/commits/0af61b22953832e72cdbd4fec4f986a02df947f2
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcporter/package.nix | 64 ++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcporter/package.nix

diff --git a/pkgs/by-name/mc/mcporter/package.nix b/pkgs/by-name/mc/mcporter/package.nix
new file mode 100644
index 000000000000..8dc486d3b8cf
--- /dev/null
+++ b/pkgs/by-name/mc/mcporter/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nodejs,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm,
+  npmHooks,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mcporter";
+  version = "0.7.3";
+
+  src = fetchFromGitHub {
+    owner = "steipete";
+    repo = "mcporter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-x/2Ln6kohj59RSJgctWlYKckmGbWjY2ryPaLhoj0Q48=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 2;
+    hash = "sha256-0nc+jYANd95/R+BrkGRHcdqw9/RqMja88qkVvHtj1W4=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpm
+    npmHooks.npmInstallHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm run build
+
+    runHook postBuild
+  '';
+
+  dontNpmPrune = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TypeScript runtime and CLI for connecting to configured Model Context Protocol servers";
+    homepage = "https://github.com/steipete/mcporter";
+    changelog = "https://github.com/steipete/mcporter/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mkg20001 ];
+    mainProgram = "mcporter";
+  };
+})
