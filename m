From: "Manfred Macx" <mfmacx@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readability-js-server: init at 2.0.1
Date: Sun, 04 Oct 2026 11:14:18 +0000
Message-ID: <570126.patch.089287ed259b@nixpkgs.nixlore.dev>
In-Reply-To: <570126@nixpkgs.nixlore.dev>
References: <570126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570126/commits/089287ed259b412662861bf498bd343b6867537a
X-GitHub-Login: manfredmacx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mozilla's Readability.js (the Firefox Reader View engine) wrapped as a
small Express HTTP service. No nixpkgs package previously covered this
server mode - readability-cli and readability-extractor both exist, but
both are oneshot CLI wrappers, not long-running services. Using this to
replace an OCI container running the same upstream image in a homelab
FreshRSS setup (the extension POSTs article URLs to it and drops the
returned parsed content into feed entries).

Assisted-by: Claude Code (claude-sonnet-5)
---
 .../re/readability-js-server/package.nix      | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/re/readability-js-server/package.nix

diff --git a/pkgs/by-name/re/readability-js-server/package.nix b/pkgs/by-name/re/readability-js-server/package.nix
new file mode 100644
index 000000000000..9bfeeb374875
--- /dev/null
+++ b/pkgs/by-name/re/readability-js-server/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeWrapper,
+  nodejs,
+}:
+
+buildNpmPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "readability-js-server";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "phpdocker-io";
+    repo = "readability-js-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7Pg6SCKCJttrxjqQfrUHIrWRg0LhPO+76yLsDG/YZmo=";
+  };
+
+  npmDepsHash = "sha256-VYupkbV8XEnc9DjH+h9twJFhFCp9ulo4X2tnQxkDsLY=";
+
+  dontNpmBuild = true;
+
+  # A root Makefile exists (for the Helm chart under charts/), so stdenv's
+  # default buildPhase runs `make`'s first target - which chains into
+  # `helm-verify`, requiring a `helm` binary that isn't in the sandbox.
+  # There's nothing to actually build here (plain JS, no bundler), so no-op.
+  buildPhase = ''
+    runHook preBuild
+    runHook postBuild
+  '';
+
+  doCheck = false;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    local -r packageOut="$out/lib/node_modules/readability-js-server"
+    mkdir -p "$packageOut"
+    cp -r src package.json node_modules "$packageOut/"
+
+    makeWrapper '${lib.getExe' nodejs "node"}' "$out/bin/readability-js-server" \
+      --add-flags "$packageOut/src/server.js" \
+      --chdir "$packageOut"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Mozilla's Readability.js (Firefox Reader View engine) wrapped as an HTTP service";
+    homepage = "https://github.com/phpdocker-io/readability-js-server";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ manfredmacx ];
+    mainProgram = "readability-js-server";
+  };
+})
