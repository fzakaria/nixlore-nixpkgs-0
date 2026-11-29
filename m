From: "Eren Can Ucar" <116668477+erencanucarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arctis-chatmix: init at 0.1.0
Date: Sun, 29 Nov 2026 12:35:35 +0000
Message-ID: <595018.patch.93ed20cc20d5@nixpkgs.nixlore.dev>
In-Reply-To: <595018@nixpkgs.nixlore.dev>
References: <595018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595018/commits/93ed20cc20d52c74b273ec6c5e638075a2fa90c1
X-GitHub-Login: erencanucarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ar/arctis-chatmix/package.nix | 69 ++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/ar/arctis-chatmix/package.nix

diff --git a/pkgs/by-name/ar/arctis-chatmix/package.nix b/pkgs/by-name/ar/arctis-chatmix/package.nix
new file mode 100644
index 000000000000..63be0ddddf1a
--- /dev/null
+++ b/pkgs/by-name/ar/arctis-chatmix/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+  runtimeShell,
+  coreutils,
+  gnugrep,
+  jq,
+  pipewire,
+  pulseaudio,
+  wireplumber,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "arctis-chatmix";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "erencanucarr";
+    repo = "arctis-chatmix.nix";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ReCG/N4dKvPL9N9HDcYIhS9O3NpRCNxQnt3uZ8kpjVs=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    {
+      echo "#!${runtimeShell}"
+      echo "set -o errexit -o nounset -o pipefail"
+      cat arctis-chatmix.sh
+    } > $out/bin/arctis-chatmix
+    chmod +x $out/bin/arctis-chatmix
+    wrapProgram $out/bin/arctis-chatmix \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          gnugrep
+          jq
+          pipewire
+          pulseaudio
+          wireplumber
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Turns the ChatMix wheel of the SteelSeries Arctis 7+ family into a game/chat mixer on PipeWire";
+    homepage = "https://github.com/erencanucarr/arctis-chatmix.nix";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ erencanucarr ];
+    platforms = lib.platforms.linux;
+    mainProgram = "arctis-chatmix";
+  };
+})
