From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stalwart_1_0.spam-filter: 3.0.2 -> 3.0.3
Date: Mon, 26 Oct 2026 20:21:37 +0000
Message-ID: <579380.patch.b526b014c0c7@nixpkgs.nixlore.dev>
In-Reply-To: <579380@nixpkgs.nixlore.dev>
References: <579380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579380/commits/b526b014c0c7413f2587998d1c57e7674a2aad1c
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: stalwartlabs/spam-filter@v3.0.2...v3.0.3
* changelog: https://github.com/stalwartlabs/spam-filter/releases/tag/v3.0.3
---
 pkgs/by-name/st/stalwart_1_0/package.nix     |  2 +
 pkgs/by-name/st/stalwart_1_0/spam-filter.nix | 54 ++++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/st/stalwart_1_0/spam-filter.nix

diff --git a/pkgs/by-name/st/stalwart_1_0/package.nix b/pkgs/by-name/st/stalwart_1_0/package.nix
index 66310a514cbd..4f20ccad6684 100644
--- a/pkgs/by-name/st/stalwart_1_0/package.nix
+++ b/pkgs/by-name/st/stalwart_1_0/package.nix
@@ -248,10 +248,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru = {
     inherit rocksdb; # make used rocksdb version available (e.g., for backup scripts)
     webui = callPackage ./webui.nix { };
+    spam-filter = callPackage ./spam-filter.nix { };
     # subpackages have distinct version numbers, so we can't use nix-update's `--subpackage`
     updateScript = _experimental-update-script-combinators.sequence [
       (nix-update-script { })
       (nix-update-script { attrPath = "stalwart_1_0.webui"; })
+      (nix-update-script { attrPath = "stalwart_1_0.spam-filter"; })
     ];
   };
 
diff --git a/pkgs/by-name/st/stalwart_1_0/spam-filter.nix b/pkgs/by-name/st/stalwart_1_0/spam-filter.nix
new file mode 100644
index 000000000000..0da84172239c
--- /dev/null
+++ b/pkgs/by-name/st/stalwart_1_0/spam-filter.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+  stalwart_1_0,
+  nix-update-script,
+  python3,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "spam-filter";
+  version = "3.0.3";
+
+  src = fetchFromGitHub {
+    owner = "stalwartlabs";
+    repo = "spam-filter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-guNyl8SpdCT2gM+kA0vqN/JIUCqD7T1yPtbzUh6n37w=";
+  };
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ python3 ];
+
+  buildPhase = ''
+    runHook preBuild
+    python3 generate_rules_json.py
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp spam-filter-rules.json.gz $out
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Spam filter module for the Stalwart server";
+    homepage = "https://github.com/stalwartlabs/spam-filter";
+    changelog = "https://github.com/stalwartlabs/spam-filter/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
+    inherit (stalwart_1_0.meta) maintainers;
+  };
+})
