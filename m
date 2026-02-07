From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wigglypaint: init at 1.4
Date: Sat, 07 Feb 2026 01:21:06 +0000
Message-ID: <487810.patch.829323a333b4@nixpkgs.nixlore.dev>
In-Reply-To: <487810@nixpkgs.nixlore.dev>
References: <487810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487810/commits/829323a333b43b7f19b217d8ec342a501fe6eb3d
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wigglypaint/package.nix | 41 +++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/wi/wigglypaint/package.nix

diff --git a/pkgs/by-name/wi/wigglypaint/package.nix b/pkgs/by-name/wi/wigglypaint/package.nix
new file mode 100644
index 000000000000..b5414f63c766
--- /dev/null
+++ b/pkgs/by-name/wi/wigglypaint/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  decker,
+  makeWrapper,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "wigglypaint";
+  version = "1.4";
+
+  src = fetchurl {
+    url = "https://web.archive.org/web/20260207010416if_/https://itchio-mirror.cb031a832f44726753d6267436f3b414.r2.cloudflarestorage.com/upload2/game/2398889/15143914?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=3edfcce40115d057d0b5606758e7e9ee%2F20260207%2Fauto%2Fs3%2Faws4_request&X-Amz-Date=20260207T010330Z&X-Amz-Expires=60&X-Amz-SignedHeaders=host&X-Amz-Signature=48f3a1889c8898ad615ea14c12ceb216ae61ae334a612b06da658b08c96b4d37";
+    hash = "sha256-7Yoe0/QSDqOiOsuBmEeYpX2pV4NGCQDLZI5H0VQtPMY=";
+  };
+
+  dontUnpack = true;
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/bin"
+    install -Dm0644 "$src" "$out/share/wigglypaint/WigglyPaint.deck"
+    makeWrapper ${decker}/bin/decker "$out/bin/wigglypaint" \
+      --add-flags "$out/share/wigglypaint/WigglyPaint.deck"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Juicy, jiggly drawing program built with Decker";
+    homepage = "https://internet-janitor.itch.io/wigglypaint";
+    downloadPage = "https://internet-janitor.itch.io/wigglypaint";
+    license = lib.licenses.unfree;
+    inherit (decker.meta) platforms;
+    mainProgram = "wigglypaint";
+    maintainers = with lib.maintainers; [ mio ];
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+  };
+})
