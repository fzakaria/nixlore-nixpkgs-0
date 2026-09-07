From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joaosreis@outlook.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] busybar-manager: init at 0-unstable-2026-08-28
Date: Mon, 07 Sep 2026 13:59:22 +0000
Message-ID: <560897.patch.25dedfc081a4@nixpkgs.nixlore.dev>
In-Reply-To: <560897@nixpkgs.nixlore.dev>
References: <560897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560897/commits/25dedfc081a4db8e254489cd0a80b193b8799b82
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/busybar-manager/package.nix | 96 +++++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/bu/busybar-manager/package.nix

diff --git a/pkgs/by-name/bu/busybar-manager/package.nix b/pkgs/by-name/bu/busybar-manager/package.nix
new file mode 100644
index 000000000000..251b0c969e15
--- /dev/null
+++ b/pkgs/by-name/bu/busybar-manager/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenv,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeWrapper,
+  nodejs_22,
+  python3,
+  unstableGitUpdater,
+}:
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    web = buildNpmPackage {
+      pname = "busybar-manager";
+
+      version = "0.1.0";
+
+      src = "${finalAttrs.src}/web";
+
+      strictDeps = true;
+
+      __structuredAttrs = true;
+
+      nodejs = nodejs_22;
+
+      npmDepsHash = "sha256-p058o++0KjcWhjW/XG6U/+V77X7UFtT54GnFnxGqtPg=";
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p $out
+        cp -r dist $out
+
+        runHook postInstall
+      '';
+    };
+  in
+  {
+    pname = "busybar-manager";
+    version = "0-unstable-2026-08-28";
+
+    src = fetchFromGitHub {
+      owner = "maxswinkels";
+      repo = "busybar-manager";
+      rev = "70dc7530aa9e14203701f6c460c2aa1cbe68612f";
+      hash = "sha256-QMqMrLG17MK5LWdu5tiQmrALt/HQA58PfQaPv9NZdZY=";
+    };
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    strictDeps = true;
+
+    __structuredAttrs = true;
+
+    dontBuild = true;
+
+    postPatch = ''
+      substituteInPlace server.js \
+        --replace-fail \
+          'const WEB_DIST = path.join(ROOT, "web", "dist");' \
+          "const WEB_DIST = \"$out/share/busybar-manager/web/dist\";" \
+        --replace-fail \
+          'const APPS_INSTALL_DIR = path.join(ROOT, "apps");' \
+          'const APPS_INSTALL_DIR = process.env.BUSYBAR_MANAGER_APPS_DIR || path.join(ROOT, "apps");'
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      # Install the server.js and package.json files.
+      install -Dm644 server.js    "$out/share/busybar-manager/server.js"
+      install -Dm644 package.json "$out/share/busybar-manager/package.json"
+
+      # Embed the built web dashboard at the path server.js expects.
+      mkdir -p "$out/share/busybar-manager/web"
+      cp -r "${web}/dist" "$out/share/busybar-manager/web"
+
+      # Wrapper: launch server.js with the bundled Node, point python to the Nix store
+      makeWrapper "${lib.getExe nodejs_22}" "$out/bin/busybar-manager" \
+        --add-flags "$out/share/busybar-manager/server.js" \
+        --set    BUSYBAR_PYTHON          "${lib.getExe python3}"
+
+      runHook postInstall
+    '';
+
+    passthru.updateScript = unstableGitUpdater { };
+
+    meta = {
+      description = "Run, manage and monitor apps for the BUSY Bar";
+      homepage = "https://github.com/maxswinkels/busybar-manager";
+      license = lib.licenses.mit;
+      maintainers = [ lib.maintainers.joaosreis ];
+    };
+  }
+)
