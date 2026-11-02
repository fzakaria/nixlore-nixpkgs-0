From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silverfort-client: add HTTPS proxy support patch
Date: Mon, 02 Nov 2026 10:08:43 +0000
Message-ID: <582174.patch.bc5aa759de1e@nixpkgs.nixlore.dev>
In-Reply-To: <582174@nixpkgs.nixlore.dev>
References: <582174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582174/commits/bc5aa759de1eb7c677c05b493ca1e43f78b86a3e
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch Silverfort to support HTTPS proxies by setting the $https_proxy
variable.

This commit also switches from patching using substituteInPlace to
formatting the code using biome first and then patching it using a patch
file.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../dont-delete-envfile.patch                 | 16 ++++
 .../https-proxy-support.patch                 | 28 +++++++
 .../si/silverfort-client/package-lock.json    | 75 +++++++++++++++++++
 .../by-name/si/silverfort-client/package.json |  5 ++
 pkgs/by-name/si/silverfort-client/package.nix | 21 +++++-
 5 files changed, 143 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/si/silverfort-client/dont-delete-envfile.patch
 create mode 100644 pkgs/by-name/si/silverfort-client/https-proxy-support.patch
 create mode 100644 pkgs/by-name/si/silverfort-client/package-lock.json
 create mode 100644 pkgs/by-name/si/silverfort-client/package.json

diff --git a/pkgs/by-name/si/silverfort-client/dont-delete-envfile.patch b/pkgs/by-name/si/silverfort-client/dont-delete-envfile.patch
new file mode 100644
index 000000000000..d4f8ae6361a2
--- /dev/null
+++ b/pkgs/by-name/si/silverfort-client/dont-delete-envfile.patch
@@ -0,0 +1,16 @@
+diff --git a/main.js b/main.js
+index 717bc39..0f354cf 100644
+--- a/main.js
++++ b/main.js
+@@ -292,11 +292,6 @@ const getTokenDetails = (e) => jwt.decode(e),
+ 			r.SF_MESSAGING_URL && (e = r.SF_MESSAGING_URL),
+ 				r.SF_CONNECTION_TOKEN && (n = r.SF_CONNECTION_TOKEN),
+ 				r.SF_DISABLE_STARTUP && (o = r.SF_DISABLE_STARTUP);
+-			try {
+-				await fsPromises.unlink(t, { force: !0 });
+-			} catch (e) {
+-				log.error(`failed to delete env file (${t})`, e.toString());
+-			}
+ 			return log.info(`Env vars loaded from file. (${t}) `), { url: e, id: n };
+ 		} catch (e) {
+ 			log.error("failed to read from env file", e.toString());
diff --git a/pkgs/by-name/si/silverfort-client/https-proxy-support.patch b/pkgs/by-name/si/silverfort-client/https-proxy-support.patch
new file mode 100644
index 000000000000..aa7173657760
--- /dev/null
+++ b/pkgs/by-name/si/silverfort-client/https-proxy-support.patch
@@ -0,0 +1,28 @@
+diff --git a/main.js b/main.js
+index 0f354cf..1bfac3a 100644
+--- a/main.js
++++ b/main.js
+@@ -1,6 +1,7 @@
+ const fs = require("fs"),
+ 	fsPromises = require("fs").promises,
+ 	https = require("https"),
++	{ HttpsProxyAgent } = require("https-proxy-agent");
+ 	url = require("url"),
+ 	path = require("path"),
+ 	util = require("util"),
+@@ -486,6 +487,7 @@ const changeWorkingMode = () => {
+ 		let e = 0;
+ 		const n = connectionOptions[currentWorkingMode],
+ 			o = getPairedTokens();
++		const proxy = process.env.https_proxy;
+ 		(socket = io(n, {
+ 			rejectUnauthorized: !1,
+ 			transports: ["websocket"],
+@@ -495,6 +497,7 @@ const changeWorkingMode = () => {
+ 				accessToken: accessToken,
+ 				refreshToken: 0 === o.length && pairedTokenId ? pairedTokenId : void 0,
+ 			},
++			...(proxy) && { agent: new HttpsProxyAgent(proxy) },
+ 		})),
+ 			socket.on("connect", () => {
+ 				log.info(`Primary: socket.io connected to ${n}`),
diff --git a/pkgs/by-name/si/silverfort-client/package-lock.json b/pkgs/by-name/si/silverfort-client/package-lock.json
new file mode 100644
index 000000000000..72573e9c7fec
--- /dev/null
+++ b/pkgs/by-name/si/silverfort-client/package-lock.json
@@ -0,0 +1,75 @@
+{
+  "name": "silverfort",
+  "lockfileVersion": 3,
+  "requires": true,
+  "packages": {
+    "": {
+      "dependencies": {
+        "https-proxy-agent": "^9.1.0"
+      }
+    },
+    "node_modules/agent-base": {
+      "version": "9.0.0",
+      "resolved": "https://registry.npmjs.org/agent-base/-/agent-base-9.0.0.tgz",
+      "integrity": "sha512-TQf59BsZnytt8GdJKLPfUZ54g/iaUL2OWDSFCCvMOhsHduDQxO8xC4PNeyIkVcA5KwL2phPSv0douC0fgWzmnA==",
+      "license": "MIT",
+      "engines": {
+        "node": ">= 20"
+      }
+    },
+    "node_modules/debug": {
+      "version": "4.4.3",
+      "resolved": "https://registry.npmjs.org/debug/-/debug-4.4.3.tgz",
+      "integrity": "sha512-RGwwWnwQvkVfavKVt22FGLw+xYSdzARwm0ru6DhTVA3umU5hZc28V3kO4stgYryrTlLpuvgI9GiijltAjNbcqA==",
+      "license": "MIT",
+      "dependencies": {
+        "ms": "^2.1.3"
+      },
+      "engines": {
+        "node": ">=6.0"
+      },
+      "peerDependenciesMeta": {
+        "supports-color": {
+          "optional": true
+        }
+      }
+    },
+    "node_modules/https-proxy-agent": {
+      "version": "9.1.0",
+      "resolved": "https://registry.npmjs.org/https-proxy-agent/-/https-proxy-agent-9.1.0.tgz",
+      "integrity": "sha512-ag87y7cJJ9/3+GxFr8Oy4O5faDsGRGnBGsJj/YjOSsSx/5eadKLYTMPlzuR6obgoCDDm0abAAZitXXQkMOPSpA==",
+      "license": "MIT",
+      "dependencies": {
+        "agent-base": "9.0.0",
+        "debug": "^4.3.4",
+        "proxy-agent-negotiate": "1.1.0"
+      },
+      "engines": {
+        "node": ">= 20"
+      }
+    },
+    "node_modules/ms": {
+      "version": "2.1.3",
+      "resolved": "https://registry.npmjs.org/ms/-/ms-2.1.3.tgz",
+      "integrity": "sha512-6FlzubTLZG3J2a/NVCAleEhjzq5oxgHyaCU9yYXvcLsvoVaHJq/s5xXI6/XXP6tz7R9xAOtHnSO/tXtF3WRTlA==",
+      "license": "MIT"
+    },
+    "node_modules/proxy-agent-negotiate": {
+      "version": "1.1.0",
+      "resolved": "https://registry.npmjs.org/proxy-agent-negotiate/-/proxy-agent-negotiate-1.1.0.tgz",
+      "integrity": "sha512-N8IBcM3UgCVzz2L2Lqv8DVntDnnC8/hiV4nEDUPkqq72TPUgYWjQc+bdZlBPZK9LzPAvOY//gAt0S0DApoOXWQ==",
+      "license": "MIT",
+      "engines": {
+        "node": ">= 20"
+      },
+      "peerDependencies": {
+        "kerberos": "^2.0.0"
+      },
+      "peerDependenciesMeta": {
+        "kerberos": {
+          "optional": true
+        }
+      }
+    }
+  }
+}
diff --git a/pkgs/by-name/si/silverfort-client/package.json b/pkgs/by-name/si/silverfort-client/package.json
new file mode 100644
index 000000000000..bc477b888881
--- /dev/null
+++ b/pkgs/by-name/si/silverfort-client/package.json
@@ -0,0 +1,5 @@
+{
+  "dependencies": {
+    "https-proxy-agent": "^9.1.0"
+  }
+}
diff --git a/pkgs/by-name/si/silverfort-client/package.nix b/pkgs/by-name/si/silverfort-client/package.nix
index 2163ed3b4530..36ab3e477c72 100644
--- a/pkgs/by-name/si/silverfort-client/package.nix
+++ b/pkgs/by-name/si/silverfort-client/package.nix
@@ -5,9 +5,12 @@
   copyDesktopItems,
   makeDesktopItem,
   wrapGAppsHook3,
+  importNpmLock,
   asar,
+  biome,
   dpkg,
   electron,
+  nodejs,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "silverfort-client";
@@ -29,6 +32,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     asar
+    biome
     copyDesktopItems
     dpkg
     wrapGAppsHook3
@@ -61,15 +65,28 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     })
   ];
 
+  npmDeps = importNpmLock.buildNodeModules {
+    inherit nodejs;
+    package = builtins.fromJSON (builtins.readFile ./package.json);
+    packageLock = builtins.fromJSON (builtins.readFile ./package-lock.json);
+  };
+
   postPatch = ''
     asar extract "opt/Silverfort Client/resources/app.asar" $TMP/work
 
+    # Format minified JavaScript code
+    biome format --write "$TMP"/work/build/electron/main.js
+
     # By default, Silverfort will delete the envfile after it has been read one time.
     # This file is located at "~/.config/Silverfort Client/config.env" and can be configured
     # to store environment variables in JSON format.
     # For example: `{"SF_MESSAGING_URL":"https://example-sdms-server.net"}`
-    substituteInPlace $TMP/work/build/electron/main.js --replace-fail \
-      'try{await fsPromises.unlink(t,{force:!0})}catch(e){log.error(`failed to delete env file (''${t})`,e.toString())}' ""
+    patch -p1 -d "$TMP"/work/build/electron < ${./dont-delete-envfile.patch}
+
+    # Patch Silverfort to work behind corporate proxies
+    # by setting '$https_proxy' environment variable.
+    cp -r "${finalAttrs.npmDeps}"/node_modules/* "$TMP"/work/node_modules
+    patch -p1 -d "$TMP"/work/build/electron < ${./https-proxy-support.patch}
   '';
 
   installPhase = ''
