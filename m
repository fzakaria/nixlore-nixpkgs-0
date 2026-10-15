From: "Philip Munksgaard" <philip@munksgaard.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steady: init at 0.22.2
Date: Thu, 15 Oct 2026 13:29:39 +0000
Message-ID: <574458.patch.19b2ff7b782a@nixpkgs.nixlore.dev>
In-Reply-To: <574458@nixpkgs.nixlore.dev>
References: <574458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574458/commits/19b2ff7b782aac184907ef196cb9d4fd4e2a6ad3
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steady is used for https://github.com/anthropics/anthropic-cli, which will be
added in a follow-up PR.
---
 pkgs/by-name/st/steady/package.nix | 72 ++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/st/steady/package.nix

diff --git a/pkgs/by-name/st/steady/package.nix b/pkgs/by-name/st/steady/package.nix
new file mode 100644
index 000000000000..1fdcd0c7fc1f
--- /dev/null
+++ b/pkgs/by-name/st/steady/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  nix-update-script,
+  stdenvNoCC,
+  fetchFromGitHub,
+  deno,
+  versionCheckHook,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "steady";
+  version = "0.22.2";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dgellow";
+    repo = "steady";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cUVH9jJwFi9Jm8vYvrYbRCNBS88adReqC4ByKKQhou8=";
+
+    nativeBuildInputs = [ deno ];
+    postFetch = ''
+      cd "$out"
+      export DENO_DIR="$TMPDIR/deno"
+      deno install --entrypoint --vendor --frozen cmd/steady.ts
+
+      # The lockfile pins versions; discard mutable registry version lists.
+      for manifest in vendor/jsr.io/@*/*/meta.json; do
+        echo '{"versions":{}}' > "$manifest"
+      done
+    '';
+  };
+
+  nativeBuildInputs = [ deno ];
+
+  buildPhase = ''
+    runHook preBuild
+    export DENO_DIR="$TMPDIR/deno"
+    export DENORT_BIN="${deno.denort}/bin/denort"
+    deno compile --vendor --frozen --cached-only --no-code-cache \
+      --allow-read --allow-write --allow-net --allow-env \
+      --output steady cmd/steady.ts
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 steady "$out/bin/steady"
+    runHook postInstall
+  '';
+
+  # Stripping would remove the JavaScript embedded in the Deno executable.
+  dontStrip = true;
+
+  doInstallCheck = stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "OpenAPI mock server with request validation and response generation";
+    homepage = "https://github.com/dgellow/steady";
+    changelog = "https://github.com/dgellow/steady/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ munksgaard ];
+    mainProgram = "steady";
+    inherit (deno.meta) platforms;
+  };
+})
