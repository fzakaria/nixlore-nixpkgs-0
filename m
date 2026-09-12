From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acxi: init at 3.6.03
Date: Sat, 12 Sep 2026 10:29:30 +0000
Message-ID: <562553.patch.9bc799d9053e@nixpkgs.nixlore.dev>
In-Reply-To: <562553@nixpkgs.nixlore.dev>
References: <562553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562553/commits/9bc799d9053eb8528cc48654ccf75d7d2fd5f4a7
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #210939
---
 pkgs/by-name/ac/acxi/package.nix | 66 ++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/ac/acxi/package.nix

diff --git a/pkgs/by-name/ac/acxi/package.nix b/pkgs/by-name/ac/acxi/package.nix
new file mode 100644
index 000000000000..e971ad42bb06
--- /dev/null
+++ b/pkgs/by-name/ac/acxi/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromCodeberg,
+  coreutils,
+  ffmpeg,
+  flac,
+  installShellFiles,
+  lame,
+  opus-tools,
+  perl,
+  vorbis-tools,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "acxi";
+  version = "3.6.03";
+
+  src = fetchFromCodeberg {
+    owner = "smxi";
+    repo = "acxi";
+    tag = finalAttrs.version;
+    hash = "sha256-sdljl4nSNfGx8WB1S+f7kXx+KGijUWo+UzD9J+B/hTY=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  buildInputs = [
+    perl
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    installBin acxi
+    installManPage acxi.1
+    install -Dm644 acxi.conf $out/share/doc/acxi/acxi.conf.example
+    substituteInPlace $out/bin/acxi \
+      --replace-fail /usr/bin/flac ${lib.getExe' flac "flac"} \
+      --replace-fail /usr/bin/ffmpeg ${lib.getExe' ffmpeg "ffmpeg"} \
+      --replace-fail /usr/bin/ffprobe ${lib.getExe' ffmpeg "ffprobe"} \
+      --replace-fail /usr/bin/lame ${lib.getExe' lame "lame"} \
+      --replace-fail /usr/bin/oggenc ${lib.getExe' vorbis-tools "oggenc"} \
+      --replace-fail /usr/bin/opusenc ${lib.getExe' opus-tools "opusenc"} \
+      --replace-fail /usr/bin/md5sum ${lib.getExe' coreutils "md5sum"} \
+      --replace-fail /usr/bin/metaflac ${lib.getExe' flac "metaflac"} \
+      --replace-fail 'my $ALLOW_UPDATES = 1;' 'my $ALLOW_UPDATES = 0;'
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://smxi.org/";
+    changelog = "https://smxi.org/docs/acxi-changelog.htm";
+    description = "Audio conversion tool that helps sync lossless to lossy formats";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "acxi";
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = lib.platforms.all;
+  };
+})
