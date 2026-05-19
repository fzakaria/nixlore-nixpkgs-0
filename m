From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spellchecker-cli: init at 7.0.3
Date: Tue, 19 May 2026 20:19:18 +0000
Message-ID: <522048.patch.41e17b476401@nixpkgs.nixlore.dev>
In-Reply-To: <522048@nixpkgs.nixlore.dev>
References: <522048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522048/commits/41e17b4764012108f42eaa0a8735653af8110398
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spellchecker-cli/package.nix | 49 ++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/sp/spellchecker-cli/package.nix

diff --git a/pkgs/by-name/sp/spellchecker-cli/package.nix b/pkgs/by-name/sp/spellchecker-cli/package.nix
new file mode 100644
index 000000000000..d0ca76d7b009
--- /dev/null
+++ b/pkgs/by-name/sp/spellchecker-cli/package.nix
@@ -0,0 +1,49 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnBuildHook,
+  yarnInstallHook,
+  nodejs,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "spellchecker-cli";
+  version = "7.0.3";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tbroadley";
+    repo = "spellchecker-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4rKUxXsZKsRDhMV0HL39yQyVNI0negCg97KsI+77oI4=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-GWIjk8eV2yYwsAfe7IY2mjO/dk9mb4vXEOvp68y4eMk=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    yarnInstallHook
+    nodejs
+  ];
+
+  yarnBuildScript = "prepack";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A command-line tool for spellchecking files";
+    homepage = "https://www.npmjs.com/package/spellchecker-cli";
+    mainProgram = "spellchecker";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ WiredMic ];
+  };
+})
