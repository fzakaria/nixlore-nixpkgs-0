From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] secretspec: 0.17.0 -> 0.18.0
Date: Tue, 04 Aug 2026 16:16:48 +0000
Message-ID: <549198.patch.16a15d2f04a2@nixpkgs.nixlore.dev>
In-Reply-To: <549198@nixpkgs.nixlore.dev>
References: <549198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549198/commits/16a15d2f04a23339ef8005362fabd79dafc51877
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cachix/secretspec/releases/tag/v0.18.0

The published crate now includes the resolution report schema, so drop
the old schema patch. Fetch the omitted Bitwarden test shim, patch its
shebang, and add its test-time jq and CA certificate requirements.

Remove libdbus and pkg-config now that the keyring backend uses zbus.

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/se/secretspec/package.nix | 30 ++++++++++++++------------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/se/secretspec/package.nix b/pkgs/by-name/se/secretspec/package.nix
index 753a3564641d..1ef2a428b36f 100644
--- a/pkgs/by-name/se/secretspec/package.nix
+++ b/pkgs/by-name/se/secretspec/package.nix
@@ -3,41 +3,43 @@
   rustPlatform,
   fetchCrate,
   fetchurl,
-  pkg-config,
-  dbus,
+  cacert,
+  jq,
   sops,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "secretspec";
-  version = "0.17.0";
+  version = "0.18.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-3UW0j5i+2r8yWaYYCtbdtiPJe8epLKeR1cpP35Bxko4=";
+    hash = "sha256-4N567/oDMgV81zlusn7TFQcDyWATvpoq879ZL/pzbuU=";
   };
 
-  cargoHash = "sha256-I6HFcWPB5TUSMtnk+SEHMxiKlPBxHLrj8zgzEWllV2w=";
+  cargoHash = "sha256-oMoRoKXjaCOER2KvKnLmSh9nKeYErh54IlQPFLHW8sE=";
 
   postPatch = ''
-    mkdir -p schema
+    mkdir -p ../tests/fixtures
     cp ${
       fetchurl {
-        url = "https://raw.githubusercontent.com/cachix/secretspec/v${finalAttrs.version}/schema/resolution-report.schema.json";
-        hash = "sha256-MDuWWa05hh3g5AtaJnoe6qDvf1XVO3C29zKJDm+f+h0=";
+        url = "https://raw.githubusercontent.com/cachix/secretspec/v${finalAttrs.version}/tests/fixtures/bw-shim.sh";
+        hash = "sha256-Xg1d8h2DOA6p0Hn9xP9TYzFN1863Wyk3QuQlFk+Y0ME=";
       }
-    } schema/resolution-report.schema.json
-    substituteInPlace src/tests.rs \
-      --replace-fail '../../schema/resolution-report.schema.json' '../schema/resolution-report.schema.json'
+    } ../tests/fixtures/bw-shim.sh
+    chmod +x ../tests/fixtures/bw-shim.sh
+    patchShebangs ../tests/fixtures/bw-shim.sh
   '';
 
-  nativeBuildInputs = [ pkg-config ];
-  nativeCheckInputs = [ sops ];
-  buildInputs = [ dbus ];
+  nativeCheckInputs = [
+    jq
+    sops
+  ];
 
   preCheck = ''
     export HOME="$TMPDIR"
+    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
   '';
 
   # A test binds to localhost, which requires an explicit Darwin sandbox exception.
