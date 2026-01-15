From: "Alice Moore" <86723305+3mdistal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bwrb: init at 0.1.3
Date: Thu, 15 Jan 2026 02:21:45 +0000
Message-ID: <480233.patch.4defa8d4ac19@nixpkgs.nixlore.dev>
In-Reply-To: <480233@nixpkgs.nixlore.dev>
References: <480233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480233/commits/4defa8d4ac19ba810d42ebef94f6b70b19de075e
X-GitHub-Login: 3mdistal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  |  5 +++
 pkgs/by-name/bw/bwrb/package.nix | 63 ++++++++++++++++++++++++++++++++
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/bw/bwrb/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c01b0b38af28..15d3844660ff 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -222,6 +222,11 @@
     github = "3JlOy-PYCCKUi";
     githubId = 46464602;
   };
+  _3mdistal = {
+    name = "Alice Alexandra Moore";
+    github = "3mdistal";
+    githubId = 86723305;
+  };
   _3noch = {
     email = "eacameron@gmail.com";
     github = "3noch";
diff --git a/pkgs/by-name/bw/bwrb/package.nix b/pkgs/by-name/bw/bwrb/package.nix
new file mode 100644
index 000000000000..793b359cae2a
--- /dev/null
+++ b/pkgs/by-name/bw/bwrb/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nodejs_22,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm,
+  npmHooks,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bwrb";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "3mdistal";
+    repo = "bwrb";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-24e7HMlbSnyJ0hk345hPojKXci/8d/mt0w+kHowF0Kc=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 3;
+    hash = "sha256-tQnB4ZK/METdbKygyJOS2evT5vW3kQz7RipSpFgKfjI=";
+  };
+
+  postPatch = ''
+    node -e 'const fs = require("fs"); const pkg = JSON.parse(fs.readFileSync("package.json", "utf8")); delete pkg.packageManager; fs.writeFileSync("package.json", JSON.stringify(pkg, null, 2));'
+  '';
+
+  nativeBuildInputs = [
+    nodejs_22
+    pnpmConfigHook
+    pnpm
+    npmHooks.npmInstallHook
+  ];
+
+  preConfigure = ''
+    export HOME="$TMPDIR"
+    export XDG_CACHE_HOME="$TMPDIR"
+  '';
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
+    description = "Schema-driven note management for markdown vaults";
+    homepage = "https://github.com/3mdistal/bwrb";
+    changelog = "https://github.com/3mdistal/bwrb/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ _3mdistal ];
+    mainProgram = "bwrb";
+    platforms = nodejs_22.meta.platforms;
+  };
+})
