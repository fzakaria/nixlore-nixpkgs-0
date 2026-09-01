From: "Aaron" <niceboy@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sub2api: init at 0.2.5
Date: Tue, 01 Sep 2026 07:58:15 +0000
Message-ID: <558711.patch.24931943dee4@nixpkgs.nixlore.dev>
In-Reply-To: <558711@nixpkgs.nixlore.dev>
References: <558711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558711/commits/24931943dee4547fc967e12a3e807b1dcff00bb8
X-GitHub-Login: 27Aaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/su/sub2api/package.nix | 117 ++++++++++++++++++++++++++++
 1 file changed, 117 insertions(+)
 create mode 100644 pkgs/by-name/su/sub2api/package.nix

diff --git a/pkgs/by-name/su/sub2api/package.nix b/pkgs/by-name/su/sub2api/package.nix
new file mode 100644
index 000000000000..3bc3baa57843
--- /dev/null
+++ b/pkgs/by-name/su/sub2api/package.nix
@@ -0,0 +1,117 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  makeWrapper,
+  nix-update-script,
+  nodejs_24,
+  pnpm_10,
+  pnpmConfigHook,
+  stdenvNoCC,
+}:
+
+let
+  pnpm' = pnpm_10;
+in
+buildGo127Module (finalAttrs: {
+  pname = "sub2api";
+  version = "0.2.5";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Wei-Shaw";
+    repo = "sub2api";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kVoUQUHs/KjbkxbJNds9AY13GUbSu+nCX4LJcWFBdYI=";
+  };
+
+  modRoot = "backend";
+  subPackages = [ "cmd/server" ];
+  vendorHash = "sha256-V2O7HBFjvq7BzYclTNO6eVZ3IcXl5Kx8PAIKizSPIqk=";
+
+  tags = [ "embed" ];
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+    "-X main.BuildType=release"
+  ];
+
+  preBuild = ''
+    cp -r ${finalAttrs.passthru.frontend} internal/web/dist
+  '';
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    mv $out/bin/server $out/bin/sub2api
+
+    mkdir -p $out/share/sub2api
+    cp -r resources $out/share/sub2api/
+
+    wrapProgram $out/bin/sub2api \
+      --set-default PRICING_FALLBACK_FILE \
+        "$out/share/sub2api/resources/model-pricing/model_prices_and_context_window.json"
+  '';
+
+  passthru = {
+    frontend = stdenvNoCC.mkDerivation (frontendAttrs: {
+      pname = "${finalAttrs.pname}-frontend";
+      inherit (finalAttrs) version src;
+
+      sourceRoot = "${frontendAttrs.src.name}/frontend";
+
+      pnpmDeps = fetchPnpmDeps {
+        inherit (frontendAttrs)
+          pname
+          version
+          src
+          sourceRoot
+          ;
+        pnpm = pnpm';
+        fetcherVersion = 4;
+        hash = "sha256-D6lEnYH90wrum1mYHWYJZ2vGOghADxKnNcYxgKz2/10=";
+      };
+
+      nativeBuildInputs = [
+        nodejs_24
+        pnpmConfigHook
+        pnpm'
+      ];
+
+      buildPhase = ''
+        runHook preBuild
+        pnpm exec vue-tsc -b
+        pnpm exec vite build --outDir "$TMPDIR/dist"
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+        cp -r "$TMPDIR/dist" $out
+        runHook postInstall
+      '';
+    });
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "frontend"
+      ];
+    };
+  };
+
+  meta = {
+    description = "AI API gateway platform for distributing and managing AI subscription API quotas";
+    homepage = "https://github.com/Wei-Shaw/sub2api";
+    changelog = "https://github.com/Wei-Shaw/sub2api/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.lgpl3Plus;
+    mainProgram = "sub2api";
+    maintainers = with lib.maintainers; [ _27Aaron ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
