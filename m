From: "Luca Ruperto" <lukelr2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m4b-tool: init at 0.5.2
Date: Sun, 09 Aug 2026 20:23:37 +0000
Message-ID: <550892.patch.b568312d2635@nixpkgs.nixlore.dev>
In-Reply-To: <550892@nixpkgs.nixlore.dev>
References: <550892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550892/commits/b568312d26354edc4176fb0f09845daa55f0e5f7
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/m4/m4b-tool/package.nix | 78 ++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/m4/m4b-tool/package.nix

diff --git a/pkgs/by-name/m4/m4b-tool/package.nix b/pkgs/by-name/m4/m4b-tool/package.nix
new file mode 100644
index 000000000000..a93e4b561705
--- /dev/null
+++ b/pkgs/by-name/m4/m4b-tool/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  fetchFromGitHub,
+  php,
+  ffmpeg-headless,
+  mp4v2,
+  fdk-aac-encoder,
+  withFdkAac ? false,
+  makeWrapper,
+  testers,
+  nix-update-script,
+}:
+
+php.buildComposerProject (finalAttrs: {
+  pname = "m4b-tool";
+  version = "0.5.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sandreas";
+    repo = "m4b-tool";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-g/qNKdrcZCPOsUn1bW0ow+35AG+rYAmqG/Kca96C86w=";
+  };
+
+  composerStrictValidation = false;
+
+  vendorHash = "sha256-6jkKVS1VwuD8uHxHA7KkLa+TQEL1ZuhSv7y2PYP9eFQ=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postPatch = ''
+    substituteInPlace bin/m4b-tool.php \
+      --replace-fail '@package_version@' '${finalAttrs.version}'
+  '';
+
+  postInstall = ''
+    find "$out/share/php/${finalAttrs.pname}" -mindepth 1 -maxdepth 1 \
+      ! -name bin \
+      ! -name src \
+      ! -name vendor \
+      ! -name composer.json \
+      ! -name composer.lock \
+      ! -name LICENSE \
+      -exec rm -rf {} +
+
+    rm -rf $out/bin
+    mkdir -p $out/bin
+
+    makeWrapper ${lib.getExe php} $out/bin/m4b-tool \
+      --add-flags "$out/share/php/${finalAttrs.pname}/bin/m4b-tool.php" \
+      --prefix PATH : ${
+        lib.makeBinPath (
+          [
+            ffmpeg-headless
+            mp4v2
+          ]
+          ++ (lib.optional withFdkAac fdk-aac-encoder)
+        )
+      } \
+      --set M4B_TOOL_DISABLE_TONE true
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+  };
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A command line utility to merge, split and chapterize audiobook files such as mp3, ogg, flac, m4a or m4b";
+    homepage = "https://github.com/sandreas/m4b-tool";
+    changelog = "https://github.com/sandreas/m4b-tool/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [ mit ] ++ lib.optional withFdkAac fraunhofer-fdk;
+    maintainers = with lib.maintainers; [ lnk3 ];
+    mainProgram = "m4b-tool";
+    platforms = php.meta.platforms;
+  };
+})
