From: "Jonas Eana" <jonas@eana.ro>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] context-mode: init at 1.0.143
Date: Mon, 25 May 2026 15:43:03 +0000
Message-ID: <524065.patch.a4702f0b5a03@nixpkgs.nixlore.dev>
In-Reply-To: <524065@nixpkgs.nixlore.dev>
References: <524065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524065/commits/a4702f0b5a03ccbba8373fb33cecbcc996511e23
X-GitHub-Login: eana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/context-mode/package.nix | 70 ++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/co/context-mode/package.nix

diff --git a/pkgs/by-name/co/context-mode/package.nix b/pkgs/by-name/co/context-mode/package.nix
new file mode 100644
index 000000000000..dc6fa3c0203c
--- /dev/null
+++ b/pkgs/by-name/co/context-mode/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  bun,
+  makeWrapper,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "context-mode";
+  version = "1.0.143";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://registry.npmjs.org/context-mode/-/context-mode-${finalAttrs.version}.tgz";
+    hash = "sha256-Qh91ZkeLN11ACg4y1lUpeDbSkTWF8QkY/oWKiHR/+og=";
+  };
+
+  sourceRoot = "package";
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/context-mode
+    cp -r \
+      server.bundle.mjs \
+      cli.bundle.mjs \
+      package.json \
+      .claude-plugin \
+      .codex-plugin \
+      bin \
+      configs \
+      hooks \
+      insight \
+      scripts \
+      skills \
+      $out/lib/context-mode/
+
+    mkdir -p $out/bin
+    # Use bun as the runtime so globalThis.Bun is set at startup, which causes
+    # db-base.js to use bun:sqlite instead of better-sqlite3 (unavailable in
+    # nixpkgs). The server.bundle.mjs shebang says "node" but we override here.
+    # Prepend bun to PATH so the server's runtime detection finds it and avoids
+    # printing a spurious "Install Bun" performance tip.
+    makeWrapper ${bun}/bin/bun $out/bin/context-mode \
+      --add-flags "$out/lib/context-mode/server.bundle.mjs" \
+      --prefix PATH : ${lib.makeBinPath [ bun ]}
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Context window optimization MCP server for AI coding agents";
+    homepage = "https://github.com/mksglu/context-mode";
+    license = lib.licenses.elastic20;
+    maintainers = with lib.maintainers; [ eana ];
+    mainProgram = "context-mode";
+  };
+})
