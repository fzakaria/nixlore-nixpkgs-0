From: "Ivan" <ivan@hu-tao.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] caelestia-firefox-theme: init at 0-unstable-2026-10-07
Date: Mon, 05 Oct 2026 21:30:21 +0000
Message-ID: <570636.patch.d61df33db2df@nixpkgs.nixlore.dev>
In-Reply-To: <570636@nixpkgs.nixlore.dev>
References: <570636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570636/commits/d61df33db2df08d80dfba4901b0310fab7a1e053
X-GitHub-Login: 1Git2Clone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../ca/caelestia-firefox-theme/package.nix    | 72 +++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/ca/caelestia-firefox-theme/package.nix

diff --git a/pkgs/by-name/ca/caelestia-firefox-theme/package.nix b/pkgs/by-name/ca/caelestia-firefox-theme/package.nix
new file mode 100644
index 000000000000..34f15d23ffa8
--- /dev/null
+++ b/pkgs/by-name/ca/caelestia-firefox-theme/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+  unstableGitUpdater,
+  coreutils,
+  fish,
+  jq,
+  inotify-tools,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "caelestia-firefox-theme";
+  version = "0-unstable-2026-10-07";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "caelestia-dots";
+    repo = "caelestia";
+    rev = "248ce84f8b1951c1e93e9e1d37b572901d3a6895";
+    hash = "sha256-kzHvG6fNVgCNpViuzC3tBbEeuFTNwsVd9XUzj/Oty2s=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/firefox/native_app";
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ fish ];
+
+  # Nix has no `/usr`. Point the manifest at this package's own copy.
+  postPatch = ''
+    substituteInPlace manifest.json \
+      --replace-fail /usr/lib/caelestia/caelestiafox $out/lib/caelestia/caelestiafox
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 manifest.json $out/lib/mozilla/native-messaging-hosts/caelestiafox.json
+    install -Dm755 app.fish $out/lib/caelestia/caelestiafox
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    wrapProgram $out/lib/caelestia/caelestiafox \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          coreutils
+          jq
+          inotify-tools
+        ]
+      }"
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Native app component of the CaelestiaFox Firefox theme";
+    longDescription = ''
+      This is the native app component of the CaelestiaFox Firefox extension.
+      For the extension to work properly, please install the Firefox extension
+      itself from the url below:
+      https://addons.mozilla.org/en-US/firefox/addon/caelestiafox
+    '';
+    homepage = "https://github.com/caelestia-dots/caelestia";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ _1Git2Clone ];
+    platforms = lib.platforms.linux;
+  };
+})
