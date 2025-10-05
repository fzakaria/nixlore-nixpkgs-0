From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] changelogen: init at 0.6.2
Date: Sun, 05 Oct 2025 09:12:38 +0000
Message-ID: <448777.patch.bff87305ed7f@nixpkgs.nixlore.dev>
In-Reply-To: <448777@nixpkgs.nixlore.dev>
References: <448777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448777/commits/bff87305ed7f15a6246df44e2c37fce4c5c1396c
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/changelogen/package.nix | 54 +++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ch/changelogen/package.nix

diff --git a/pkgs/by-name/ch/changelogen/package.nix b/pkgs/by-name/ch/changelogen/package.nix
new file mode 100644
index 000000000000..dd14b2029d0f
--- /dev/null
+++ b/pkgs/by-name/ch/changelogen/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nodejs,
+  pnpm_10,
+  npmHooks,
+}:
+let
+  pnpm = pnpm_10;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "changelogen";
+  version = "0.6.2";
+
+  src = fetchFromGitHub {
+    owner = "unjs";
+    repo = "changelogen";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-N6X9Wffl9WumCXvAt4y+vs3ZJY7NheK+O8BObmuIa/g=";
+  };
+
+  pnpmDeps = pnpm.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 2;
+    hash = "sha256-UKSIfn2iR8Ydk9ViGCgWtspZr1FjTeW49UMwTcL57UA=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm.configHook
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
+  meta = {
+    description = "Beautiful Changelogs using Conventional Commits";
+    homepage = "https://github.com/unjs/changelogen";
+    changelog = "https://github.com/unjs/changelogen/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ higherorderlogic ];
+    mainProgram = "changelogen";
+    platforms = nodejs.meta.platforms;
+  };
+})
