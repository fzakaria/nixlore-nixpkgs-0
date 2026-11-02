From: "Lyn" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] sieve-editor-gui: add package-lock.json patch to fix npm clean-install
Date: Mon, 02 Nov 2026 14:14:51 +0000
Message-ID: <582246.patch.ed932e72d03b@nixpkgs.nixlore.dev>
In-Reply-To: <582246@nixpkgs.nixlore.dev>
References: <582246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582246/commits/ed932e72d03bc3f8d0968ee9997c3607d3bd4872
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../si/sieve-editor-gui/package-lock.patch    | 26 +++++++++++++++++++
 pkgs/by-name/si/sieve-editor-gui/package.nix  |  7 ++++-
 2 files changed, 32 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/si/sieve-editor-gui/package-lock.patch

diff --git a/pkgs/by-name/si/sieve-editor-gui/package-lock.patch b/pkgs/by-name/si/sieve-editor-gui/package-lock.patch
new file mode 100644
index 000000000000..f84c2b32e3b0
--- /dev/null
+++ b/pkgs/by-name/si/sieve-editor-gui/package-lock.patch
@@ -0,0 +1,26 @@
+diff --git a/package-lock.json b/package-lock.json
+index ed0c44a3..be68889f 100644
+--- a/package-lock.json
++++ b/package-lock.json
+@@ -2107,6 +2107,21 @@
+       "integrity": "sha512-OO0pH2lK6a0hZnAdau5ItzHPI6pUlvI7jMVnxUQRtw4owF2wk8lOSabtGDCTP4Ggrg2MbGnWO9X8K1t4+fGMDw==",
+       "dev": true
+     },
++    "node_modules/fsevents": {
++      "version": "2.3.3",
++      "resolved": "https://registry.npmjs.org/fsevents/-/fsevents-2.3.3.tgz",
++      "integrity": "sha512-5xoDfX+fL7faATnagmWPpbFtwh/R77WmMMqqHGS65C3vvB0YHrgF+B1YmZ3441tMj5n63k0212XNoJwzlhffQw==",
++      "dev": true,
++      "hasInstallScript": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "darwin"
++      ],
++      "engines": {
++        "node": "^8.16.0 || ^10.6.0 || >=11.0.0"
++      }
++    },
+     "node_modules/function-bind": {
+       "version": "1.1.2",
+       "resolved": "https://registry.npmjs.org/function-bind/-/function-bind-1.1.2.tgz",
diff --git a/pkgs/by-name/si/sieve-editor-gui/package.nix b/pkgs/by-name/si/sieve-editor-gui/package.nix
index 658d2c5516fb..395532a08e5a 100644
--- a/pkgs/by-name/si/sieve-editor-gui/package.nix
+++ b/pkgs/by-name/si/sieve-editor-gui/package.nix
@@ -40,7 +40,12 @@ buildNpmPackage {
     hash = "sha256-u6mR8nAOP3Ee0j9tNcmq9oBe6/3x5xYl06KoTS7Tfbo=";
   };
 
-  npmDepsHash = "sha256-w2i7XsTx3hlsh/JbvShaxvDyFGcBpL66lMy7KL2tnzM=";
+  patches = [
+    # fsevents is missing, blocking npm clean-install on newer versions
+    ./package-lock.patch
+  ];
+
+  npmDepsHash = "sha256-eBc3l/9th329DU/Geg3tOYp/+i7kxb9qzmOSqcdMKdk=";
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ copyDesktopItems ];
 
