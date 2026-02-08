From: "ljxfstorm" <ljxf.storm@live.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gemini-cli-bin: 0.25.0 -> 0.29.5
Date: Sun, 08 Feb 2026 06:09:59 +0000
Message-ID: <488220.patch.f0482afef840@nixpkgs.nixlore.dev>
In-Reply-To: <488220@nixpkgs.nixlore.dev>
References: <488220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488220/commits/f0482afef840928756e7690d29699759f2cb46ae
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-gemini/gemini-cli/compare/v0.25.0...v0.29.5

- Update patching logic to match upstream setting renames (disable* -> enable*) introduced in v0.26.0
- Remove obsolete workaround for disabling auto-update
---
 pkgs/by-name/ge/gemini-cli-bin/package.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ge/gemini-cli-bin/package.nix b/pkgs/by-name/ge/gemini-cli-bin/package.nix
index aa35c96df451..8f9e5f6ed83c 100644
--- a/pkgs/by-name/ge/gemini-cli-bin/package.nix
+++ b/pkgs/by-name/ge/gemini-cli-bin/package.nix
@@ -10,11 +10,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gemini-cli-bin";
-  version = "0.25.0";
+  version = "0.29.5";
 
   src = fetchurl {
     url = "https://github.com/google-gemini/gemini-cli/releases/download/v${finalAttrs.version}/gemini.js";
-    hash = "sha256-7Co3DPZs/ZtdLfhZnOcpdFFQPnyeLkvxTZG+tv+FbBQ=";
+    hash = "sha256-Yzqi2l41XLNMGNqeVGru0SALc1ZVa2LS4Qk2QiiSasY=";
   };
 
   dontUnpack = true;
@@ -31,15 +31,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     install -D "$src" "$out/bin/gemini"
 
-    # ideal method to disable auto-update
-    sed -i '/disableautoupdate: {/,/}/ s/default: false/default: true/' "$out/bin/gemini"
-
-    # disable auto-update for real because the default value in settingsschema isn't cleanly applied
-    # https://github.com/google-gemini/gemini-cli/issues/13569
-    substituteInPlace $out/bin/gemini \
-      --replace-fail "settings.merged.general?.disableUpdateNag" "(settings.merged.general?.disableUpdateNag ?? true)" \
-      --replace-fail "settings.merged.general?.disableAutoUpdate ?? false" "settings.merged.general?.disableAutoUpdate ?? true" \
-      --replace-fail "settings.merged.general?.disableAutoUpdate" "(settings.merged.general?.disableAutoUpdate ?? true)"
+    # disable auto-update
+    sed -i '/enableAutoUpdate: {/,/}/ s/default: true/default: false/' "$out/bin/gemini"
 
     # use `ripgrep` from `nixpkgs`, more dependencies but prevent downloading incompatible binary on NixOS
     # this workaround can be removed once the following upstream issue is resolved:
