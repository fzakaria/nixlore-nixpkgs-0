From: "RemuSalminen" <remumooses.salminen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plymouth-gifmouth-theme: init at 1.1.0
Date: Sun, 15 Mar 2026 14:09:59 +0000
Message-ID: <500083.patch.7a0ba3e2c5f3@nixpkgs.nixlore.dev>
In-Reply-To: <500083@nixpkgs.nixlore.dev>
References: <500083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500083/commits/7a0ba3e2c5f3cc6a50fc8478d83b47ccdd3388d1
X-GitHub-Login: RemuSalminen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pl/plymouth-gifmouth-theme/package.nix    | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/pl/plymouth-gifmouth-theme/package.nix

diff --git a/pkgs/by-name/pl/plymouth-gifmouth-theme/package.nix b/pkgs/by-name/pl/plymouth-gifmouth-theme/package.nix
new file mode 100644
index 000000000000..b23dbfe2d076
--- /dev/null
+++ b/pkgs/by-name/pl/plymouth-gifmouth-theme/package.nix
@@ -0,0 +1,78 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  lib,
+  imagemagick,
+  ffmpeg,
+  gifLocal ? null,
+  gifSource ? "",
+  gifHash ? "",
+}:
+
+let
+  plymouthDir = "$out/share/plymouth/themes/gifmouth";
+  gif =
+    if gifLocal == null && gifSource == "" then
+      "./example.gif"
+    else if gifLocal != null then
+      gifLocal
+    else
+      fetchurl {
+        url = gifSource;
+        hash = gifHash;
+      };
+in
+stdenvNoCC.mkDerivation {
+  pname = "plymouth-gifmouth-theme";
+  version = "1.1.0";
+  src = fetchFromGitHub {
+    owner = "RemuSalminen";
+    repo = "gifmouth-plymouth-theme";
+    rev = "6ea689312b7601a02dcb1dbe8b3e28ce789fe1b2";
+    hash = "sha256-UHgpF2H/uu1G8J/ZSzLhr/ww8JjqEJ9gcDK+XHnogao=";
+  };
+
+  nativeBuildInputs = [
+    imagemagick
+    ffmpeg
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    ./gifmouth.sh ${gif}
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p ${plymouthDir}
+    mkdir ${plymouthDir}/frames
+    mkdir ${plymouthDir}/scripts
+
+    cp gifmouth.plymouth ${plymouthDir}
+    cp frames/* ${plymouthDir}/frames/
+    cp scripts/gifmouth.script ${plymouthDir}/scripts/
+
+    substituteInPlace ${plymouthDir}/gifmouth.plymouth --replace-fail "/usr/" "$out/"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Plymouth theme that turns any GIF/Video into an Animated theme";
+    homepage = "https://github.com/RemuSalminen/gifmouth-plymouth-theme";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ mooses ];
+  };
+}
