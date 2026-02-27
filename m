From: "Litchi Pi" <litchi.pi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tableaunoir: init at 0.1-unstable-2026-03-11
Date: Fri, 27 Feb 2026 17:23:37 +0000
Message-ID: <494879.patch.e760e4862787@nixpkgs.nixlore.dev>
In-Reply-To: <494879@nixpkgs.nixlore.dev>
References: <494879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494879/commits/e760e486278725f5ccca8358a043f55e66708db1
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Litchi Pi <litchi.pi@proton.me>
---
 pkgs/by-name/ta/tableaunoir/package-lock.json |  52 +++++++++
 pkgs/by-name/ta/tableaunoir/package.nix       | 110 ++++++++++++++++++
 2 files changed, 162 insertions(+)
 create mode 100644 pkgs/by-name/ta/tableaunoir/package-lock.json
 create mode 100644 pkgs/by-name/ta/tableaunoir/package.nix

diff --git a/pkgs/by-name/ta/tableaunoir/package-lock.json b/pkgs/by-name/ta/tableaunoir/package-lock.json
new file mode 100644
index 000000000000..69cb641a8f6f
--- /dev/null
+++ b/pkgs/by-name/ta/tableaunoir/package-lock.json
@@ -0,0 +1,52 @@
+{
+  "name": "server",
+  "lockfileVersion": 3,
+  "requires": true,
+  "packages": {
+    "": {
+      "dependencies": {
+        "small-uuid": "^1.0.1",
+        "ws": "^7.3.1"
+      }
+    },
+    "node_modules/node-uuid": {
+      "version": "1.4.8",
+      "resolved": "https://registry.npmjs.org/node-uuid/-/node-uuid-1.4.8.tgz",
+      "integrity": "sha512-TkCET/3rr9mUuRp+CpO7qfgT++aAxfDRaalQhwPFzI9BY/2rCDn6OfpZOVggi1AXfTPpfkTrg5f5WQx5G1uLxA==",
+      "deprecated": "Use uuid module instead",
+      "bin": {
+        "uuid": "bin/uuid"
+      }
+    },
+    "node_modules/small-uuid": {
+      "version": "1.0.1",
+      "resolved": "https://registry.npmjs.org/small-uuid/-/small-uuid-1.0.1.tgz",
+      "integrity": "sha512-D1uHj309ltKiPmHDthjVuPesAeklk2rCHzor9HmAL+6iONYOCu5L0rkNs+MPpW7268O2fWFBw57bhG8tDGbnDg==",
+      "license": "MIT",
+      "dependencies": {
+        "node-uuid": "^1.4.7"
+      }
+    },
+    "node_modules/ws": {
+      "version": "7.5.10",
+      "resolved": "https://registry.npmjs.org/ws/-/ws-7.5.10.tgz",
+      "integrity": "sha512-+dbF1tHwZpXcbOJdVOkzLDxZP1ailvSxM6ZweXTegylPny803bFhA+vqBYw4s31NSAk4S2Qz+AKXK9a4wkdjcQ==",
+      "license": "MIT",
+      "engines": {
+        "node": ">=8.3.0"
+      },
+      "peerDependencies": {
+        "bufferutil": "^4.0.1",
+        "utf-8-validate": "^5.0.2"
+      },
+      "peerDependenciesMeta": {
+        "bufferutil": {
+          "optional": true
+        },
+        "utf-8-validate": {
+          "optional": true
+        }
+      }
+    }
+  }
+}
diff --git a/pkgs/by-name/ta/tableaunoir/package.nix b/pkgs/by-name/ta/tableaunoir/package.nix
new file mode 100644
index 000000000000..9d3a09ecfef2
--- /dev/null
+++ b/pkgs/by-name/ta/tableaunoir/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  writeShellScript,
+
+  buildWebsocketServer ? false,
+  nodejs,
+  node ? nodejs,
+
+  buildElectronApp ? true,
+  makeWrapper,
+  electron_40,
+  electron ? electron_40,
+
+  # When using the package directly, must override these settings for frontend
+  settings ? {
+    # Required for sharing the board to others
+    # If not set, service will work as long as we don't use the share feature
+    server = {
+      websocket = "";
+      frontend = "";
+    };
+  },
+  socketAddr ? {
+    port = 8080;
+  },
+}:
+let
+  src = fetchFromGitHub {
+    owner = "tableaunoir";
+    repo = "tableaunoir";
+    rev = "a319dbe8e14d1042025a3cf974872e6c1ea77a97";
+    sha256 = "sha256-DC8pcm7loHwp8JXd8UjKaN69FAvR82J6uRb3iybA7do=";
+  };
+  version = "0.1-unstable-2026-03-11";
+
+  tableaunoir-ws-start = writeShellScript "tableaunoir-ws-start.sh" ''
+    cd $(dirname $0)
+    ${lib.getExe node} ./main.js
+  '';
+
+  wsbackend = buildNpmPackage {
+    pname = "tableaunoir-ws";
+    inherit version;
+    src = "${src}/server";
+    npmDepsHash = "sha256-TyCyrvJ/GbSPSlY2nvINe2w91u2D15Yej7aN9G4Er7c=";
+    dontBuild = true;
+    NODE_ENV = "production";
+    postPatch = ''
+      sed -i 's+{ port: 8080 }+${builtins.toJSON socketAddr}+g' main.js
+      cp ${./package-lock.json} ./package-lock.json
+    '';
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/
+      cp -r node_modules package*.json main.js $out/
+      cp ${tableaunoir-ws-start} $out/tableaunoir-ws
+      runHook postInstall
+    '';
+  };
+
+  installWebsocketServer = lib.strings.optionalString buildWebsocketServer ''
+    ln -s ${wsbackend} $out/ws-server
+  '';
+
+  installElectron = lib.strings.optionalString buildElectronApp ''
+    cp mainElectron.js $out/frontend/
+    sed -i "s+dist/index.html+$out/frontend/index.html+g" $out/frontend/mainElectron.js
+    makeWrapper '${electron}/bin/electron' "$out/bin/tableaunoir" \
+      --add-flags "$out/frontend/mainElectron.js"
+  '';
+in
+buildNpmPackage {
+  pname = "tableaunoir";
+  inherit version src;
+  __structuredAttrs = true;
+  npmDepsHash = "sha256-47rQ20kcRxYM1aUIzhfB+FCbQyMWHPfjNyRJzmrEyio=";
+  postPatch = ''
+    cat << 'EOF' > ./src/config.json
+    ${builtins.toJSON settings}
+    EOF
+  '';
+
+  nativeBuildInputs = lib.optional buildElectronApp makeWrapper;
+  ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+  preBuild = ''
+    # Requires to fetch dev dependencies as well, in order to build in production later
+    export NODE_ENV="production"
+  '';
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp -r dist/ $out/frontend
+    ${installWebsocketServer}
+    ${installElectron}
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/tableaunoir/tableaunoir";
+    description = "A lightweight online blackboard for teaching";
+    longDescription = ''
+      An online blackboard with fridge magnets for teaching, and making animations and presentations.
+      All of that in a lightweight user interface, and without coding.
+    '';
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.litchipi ];
+  };
+}
