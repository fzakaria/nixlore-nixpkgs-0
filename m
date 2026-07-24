From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librejs-cmd: init at 0-unstable-2026-07-27
Date: Fri, 24 Jul 2026 19:57:45 +0000
Message-ID: <545356.patch.742b3f3050c8@nixpkgs.nixlore.dev>
In-Reply-To: <545356@nixpkgs.nixlore.dev>
References: <545356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545356/commits/742b3f3050c8f9d24bc372b9690e8623756caa17
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librejs-cmd/package.nix | 53 +++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/li/librejs-cmd/package.nix

diff --git a/pkgs/by-name/li/librejs-cmd/package.nix b/pkgs/by-name/li/librejs-cmd/package.nix
new file mode 100644
index 000000000000..5350e53fa18d
--- /dev/null
+++ b/pkgs/by-name/li/librejs-cmd/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromCodeberg,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "librejs-cmd";
+  version = "0-unstable-2026-07-27";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromCodeberg {
+    owner = "librejs";
+    repo = "librejs-cmd";
+    rev = "d63545b9bf8d550a1e485ed859c1b46468bc5d01";
+    hash = "sha256-1L5zmFeOYg5RiGU/SRi7pOeh2cikQPTak8u1wyYjhs8=";
+  };
+
+  npmDepsHash = "sha256-2FQs7FGr1ZXgbwiqISv7ZYOcq9VMSLQkY9P3+jPEcgE=";
+  dontNpmBuild = true;
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+
+    npx qunit 'tests/unit/**/*.js'
+    node tests/integration/test-runtime-consistency.js
+    node tests/integration/test-ts-compiled.js
+
+    runHook postCheck
+  '';
+
+  # Bun and Deno entry points would run under Node.js through the wrappers
+  postInstall = ''
+    rm "$out"/bin/librejs-cmd-{bun,deno}
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Command-line tool for checking GNU LibreJS compliance of JavaScript and HTML files";
+    homepage = "https://codeberg.org/librejs/librejs-cmd";
+    license = with lib.licenses; [
+      lgpl3Plus
+      # src/librejs-storage
+      gpl3Plus
+    ];
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "librejs-cmd";
+  };
+})
