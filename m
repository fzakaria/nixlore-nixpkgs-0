From: "Guillaume Desforges" <guillaume.desforges@mistral.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] portless: init at 0.15.5
Date: Fri, 21 Aug 2026 10:36:34 +0000
Message-ID: <555014.patch.0ed39621781a@nixpkgs.nixlore.dev>
In-Reply-To: <555014@nixpkgs.nixlore.dev>
References: <555014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555014/commits/0ed39621781aeb29204aa3982a84b5a0b0c4aaf6
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portless/package.nix | 84 ++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/po/portless/package.nix

diff --git a/pkgs/by-name/po/portless/package.nix b/pkgs/by-name/po/portless/package.nix
new file mode 100644
index 000000000000..71b67ecca0f7
--- /dev/null
+++ b/pkgs/by-name/po/portless/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nodejs_24,
+  pnpm_11,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  makeWrapper,
+  openssl,
+  nix-update-script,
+}:
+
+let
+  pnpm = pnpm_11;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "portless";
+  version = "0.15.5";
+
+  src = fetchFromGitHub {
+    owner = "vercel-labs";
+    repo = "portless";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TE685ONcQs5LmyR3+4iq1lMTvCxa+m8+WxSparmeA10=";
+  };
+
+  pnpmWorkspaces = [ "portless..." ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-8IiT21zxV1bk+EE2/33IAQDls30japACTHChEDT1UVY=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    nodejs_24
+    pnpm
+    pnpmConfigHook
+  ];
+
+  strictDeps = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm --filter portless build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/portless" "$out/bin"
+    cp -r packages/portless/{dist,package.json} "$out/lib/portless/"
+    makeWrapper "${lib.getExe nodejs_24}" "$out/bin/portless" \
+      --add-flags "$out/lib/portless/dist/cli.js" \
+      --prefix PATH : ${openssl}/bin
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Replace port numbers with stable, named .localhost URLs for local development";
+    homepage = "https://portless.sh";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      GuillaumeDesforges
+      thenonameguy
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "portless";
+  };
+})
