From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/69] slidev-cli: init at 52.11.1
Date: Sun, 28 Dec 2025 20:27:19 +0000
Message-ID: <474878.patch.69252b73b2ff@nixpkgs.nixlore.dev>
In-Reply-To: <474878@nixpkgs.nixlore.dev>
References: <474878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474878/commits/69252b73b2fffe4bd58ab1d08d29f964c18fff9f
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slidev-cli/package.nix | 83 ++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/sl/slidev-cli/package.nix

diff --git a/pkgs/by-name/sl/slidev-cli/package.nix b/pkgs/by-name/sl/slidev-cli/package.nix
new file mode 100644
index 000000000000..1d187ab3e4d4
--- /dev/null
+++ b/pkgs/by-name/sl/slidev-cli/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  pnpm,
+  nodejs,
+  pnpmConfigHook,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "slidev-cli";
+  version = "52.11.1";
+
+  src = fetchFromGitHub {
+    owner = "slidevjs";
+    repo = "slidev";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AYU36NsALC4CCZVr+1PmspX6RKZkxI2xpLNUSccEPwY=";
+  };
+
+  pnpmWorkspaces = [ "@slidev/cli..." ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
+    fetcherVersion = 3;
+    hash = "sha256-nZPyqP4NruVIzONHIT6hx1Px9p8mHTK9Xt5wHEcpwBM=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpm
+  ];
+
+  buildInputs = [
+    nodejs
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm -r --filter=@slidev/cli... --parallel run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    rm -rf node_modules packages/slidev/node_modules
+    pnpm install --force --offline --production --ignore-scripts --filter=@slidev/cli...
+
+    mkdir -p $out/lib/node_modules/slidev-cli/
+    mkdir $out/bin
+    mv ./packages ./node_modules ./package.json $out/lib/node_modules/slidev-cli
+
+    ln -s $out/lib/node_modules/slidev-cli/packages/slidev/bin/slidev.mjs $out/bin/slidev
+    chmod +x $out/bin/slidev
+    patchShebangs $out/bin/slidev
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/slidevjs/slidev/releases/tag/v${finalAttrs.version}";
+    description = "Presentation slides for developers";
+    homepage = "https://sli.dev";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      pyrox0
+      pluiedev
+    ];
+    mainProgram = "slidev";
+  };
+})
