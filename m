From: "Kentaro Wuertele" <ken@wuertele.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ankiAddons.jisho-kanji-stroke-order: init at 0-unstable-2026-07-29
Date: Wed, 22 Jul 2026 16:52:03 +0000
Message-ID: <544612.patch.8dcfb82e75cc@nixpkgs.nixlore.dev>
In-Reply-To: <544612@nixpkgs.nixlore.dev>
References: <544612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544612/commits/8dcfb82e75cc380cf8f91635dddea0ac839c3acb
X-GitHub-Login: kentario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/addons/default.nix       |  2 +
 .../jisho-kanji-stroke-order/default.nix      | 74 +++++++++++++++++++
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/an/anki/addons/jisho-kanji-stroke-order/default.nix

diff --git a/pkgs/by-name/an/anki/addons/default.nix b/pkgs/by-name/an/anki/addons/default.nix
index 7645d7a9967a..44eef29594f9 100644
--- a/pkgs/by-name/an/anki/addons/default.nix
+++ b/pkgs/by-name/an/anki/addons/default.nix
@@ -16,6 +16,8 @@
 
   image-occlusion-enhanced = callPackage ./image-occlusion-enhanced { };
 
+  jisho-kanji-stroke-order = callPackage ./jisho-kanji-stroke-order { };
+
   local-audio-yomichan = callPackage ./local-audio-yomichan { };
 
   passfail2 = callPackage ./passfail2 { };
diff --git a/pkgs/by-name/an/anki/addons/jisho-kanji-stroke-order/default.nix b/pkgs/by-name/an/anki/addons/jisho-kanji-stroke-order/default.nix
new file mode 100644
index 000000000000..5bc55cb8a5a1
--- /dev/null
+++ b/pkgs/by-name/an/anki/addons/jisho-kanji-stroke-order/default.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  anki-utils,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  nodejs,
+  pnpm_11,
+  pnpmConfigHook,
+  nix-update-script,
+  kanjivg,
+}:
+let
+  pnpm = pnpm_11;
+in
+anki-utils.buildAnkiAddon (finalAttrs: {
+  pname = "jisho-kanji-stroke-order";
+  version = "0-unstable-2026-07-29";
+  src = fetchFromGitHub {
+    owner = "soleuniverse101";
+    repo = "anki-jisho-strokes";
+    rev = "23b09d2e9b79e533f33915c8a7c37b492be9bbb8";
+    hash = "sha256-LTQpVKzWEfZi4npD4Nj9by/SV5aiARBnXgONamTPriE=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpm
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-+T1jed5g8vWYLeAh+D8UHP1n6VN58BFeyJwySQvWpK8=";
+  };
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    ln -s ${kanjivg} resources/kanji
+
+    pnpm process-svg
+
+    runHook postBuild
+  '';
+
+  preInstall = ''
+    cd addon
+  '';
+
+  meta = {
+    description = "Display kanji's stroke order when hovering over it in the style of jisho.org";
+    longDescription = ''
+      This add-on must be configured to apply to certain note types. The options to configure this add-on can be found [here](https://github.com/soleuniverse101/anki-jisho-strokes/blob/main/addon/config.md).
+      Example:
+
+      ```nix
+      (pkgs.ankiAddons.jisho-kanji-stroke-order.withConfig {
+        config = {
+          note_types = [ "japanese anki deck" "*kanji*" ]
+        };
+      })
+      ```
+    '';
+    homepage = "https://github.com/soleuniverse101/anki-jisho-strokes";
+    license = lib.licenses.cc-by-sa-30;
+    maintainers = with lib.maintainers; [ kentario ];
+  };
+})
