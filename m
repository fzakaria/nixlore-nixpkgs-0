From: "Hong Jiarong" <hongjr03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rime-frost: init at 1.0.4
Date: Wed, 16 Sep 2026 03:44:20 +0000
Message-ID: <563761.patch.0d3b0979065f@nixpkgs.nixlore.dev>
In-Reply-To: <563761@nixpkgs.nixlore.dev>
References: <563761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563761/commits/0d3b0979065fae44168c180126ef2e49b0e118c4
X-GitHub-Login: hongjr03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rime-Frost (白霜拼音) is a simplified Chinese Rime schema based on
rime-ice, with dictionaries retrained from a large high-quality corpus.
---
 pkgs/by-name/ri/rime-frost/package.nix | 58 ++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ri/rime-frost/package.nix

diff --git a/pkgs/by-name/ri/rime-frost/package.nix b/pkgs/by-name/ri/rime-frost/package.nix
new file mode 100644
index 000000000000..e9f40e06581b
--- /dev/null
+++ b/pkgs/by-name/ri/rime-frost/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "rime-frost";
+  version = "1.0.4";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "gaboolic";
+    repo = "rime-frost";
+    tag = finalAttrs.version;
+    hash = "sha256-1yxbLuVcCqgHGS14AecbVL7AQFGC/wbFO7US3Onz/R0=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    rm -rf others README.md .git*
+
+    mv default.yaml rime_frost_suggestion.yaml
+
+    mkdir -p $out/share
+    cp -r . $out/share/rime-data
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = gitUpdater { ignoredVersions = "nightly"; };
+
+  meta = {
+    description = "Simplified Chinese Rime schema with retrained word frequencies";
+    longDescription = ''
+      Rime-Frost (白霜拼音) is a simplified Chinese Rime schema based on
+      rime-ice. Upstream rebuilt the dictionaries from a large high-quality
+      corpus so word frequencies are cleaner than stock rime-ice.
+      Full Pinyin and popular Double Pinyin layouts are included.
+
+      To enable the upstream `default.yaml`
+      (provided as `rime_frost_suggestion.yaml`),
+      add the following to your `default.custom.yaml`:
+
+      ```yaml
+      patch:
+        __include: rime_frost_suggestion:/
+      ```
+    '';
+    homepage = "https://github.com/gaboolic/rime-frost";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ hongjr03 ];
+  };
+})
