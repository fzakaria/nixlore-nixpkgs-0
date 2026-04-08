From: =?utf-8?q?David_S=C3=A1nchez?= <davidslt+git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prism-cli: init at 5.15.6
Date: Wed, 08 Apr 2026 22:18:27 +0000
Message-ID: <508088.patch.a90097b74b9f@nixpkgs.nixlore.dev>
In-Reply-To: <508088@nixpkgs.nixlore.dev>
References: <508088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508088/commits/a90097b74b9f48c1105719ba74c0ffa87291d929
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prism-cli/package.nix | 55 +++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/pr/prism-cli/package.nix

diff --git a/pkgs/by-name/pr/prism-cli/package.nix b/pkgs/by-name/pr/prism-cli/package.nix
new file mode 100644
index 000000000000..e3881629a097
--- /dev/null
+++ b/pkgs/by-name/pr/prism-cli/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnBuildHook,
+  nodejs,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "prism-cli";
+  version = "5.15.6";
+
+  src = fetchFromGitHub {
+    owner = "stoplightio";
+    repo = "prism";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TVY1hub6bC/4kl+DxUL7FPOQP44mQqcAUWfZP7dt3f8=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-/i0Z4IGZW/AfnaG49J0SnQPntVuEk0LvEC2S+VFN/mg=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    nodejs
+    makeWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/lib/prism" "$out/bin"
+    # -L resolves workspace symlinks (e.g. @stoplight/prism-cli -> ../../packages/cli)
+    # into real directories so the store path is self-contained.
+    cp -rL node_modules "$out/lib/prism/node_modules"
+    makeWrapper "${nodejs}/bin/node" "$out/bin/prism" \
+      --add-flags "$out/lib/prism/node_modules/@stoplight/prism-cli/dist/index.js"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Turn any OpenAPI2/3 and Postman Collection file into an API server with mocking, transformations and validations";
+    homepage = "https://github.com/stoplightio/prism";
+    changelog = "https://github.com/stoplightio/prism/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ davsanchez ];
+    mainProgram = "prism";
+    platforms = lib.platforms.unix;
+  };
+})
