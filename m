From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oc: init at 0.5.8
Date: Sun, 15 Nov 2026 18:52:38 +0000
Message-ID: <588702.patch.e951f8a1c232@nixpkgs.nixlore.dev>
In-Reply-To: <588702@nixpkgs.nixlore.dev>
References: <588702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588702/commits/e951f8a1c2326383c29015531a2230283bd28a52
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oc/package.nix | 55 ++++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/oc/oc/package.nix

diff --git a/pkgs/by-name/oc/oc/package.nix b/pkgs/by-name/oc/oc/package.nix
new file mode 100644
index 000000000000..db4a65499d86
--- /dev/null
+++ b/pkgs/by-name/oc/oc/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nodejs,
+  nodejsInstallExecutables,
+  nodejsInstallManuals,
+  npmHooks,
+  fetchNpmDeps,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "oc";
+  version = "0.5.8";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "only-cli";
+    repo = "oc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fCQ+bwlkmb1d9uO6ux+h69LgKX57GQaTiY7tQgX7+q8=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    nodejsInstallExecutables
+    nodejsInstallManuals
+    npmHooks.npmConfigHook
+    npmHooks.npmBuildHook
+    npmHooks.npmInstallHook
+  ];
+
+  npmBuildScript = "build";
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-Lsv5/5n592oqeo3Hq5JMXg+ADh6AajhGD0MrxUU6SFs=";
+  };
+
+  dontNpmBuild = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Turn any website into a compact CLI tailored for AI agents. Browse the web in hundreds of tokens, not tens of thousands";
+    homepage = "https://github.com/only-cli/oc";
+    changelog = "https://github.com/only-cli/oc/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "oc";
+    platforms = lib.platforms.all;
+  };
+})
