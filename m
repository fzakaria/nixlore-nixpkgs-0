From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arkanoid-sed: init at 1.2
Date: Thu, 08 Jan 2026 01:29:31 +0000
Message-ID: <477926.patch.376dc0075cf8@nixpkgs.nixlore.dev>
In-Reply-To: <477926@nixpkgs.nixlore.dev>
References: <477926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477926/commits/376dc0075cf862caf0229acd50ba1d6596f15165
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arkanoid-sed/package.nix | 56 ++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ar/arkanoid-sed/package.nix

diff --git a/pkgs/by-name/ar/arkanoid-sed/package.nix b/pkgs/by-name/ar/arkanoid-sed/package.nix
new file mode 100644
index 000000000000..ac66209e9c01
--- /dev/null
+++ b/pkgs/by-name/ar/arkanoid-sed/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  gnused,
+  makeWrapper,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "arkanoid-sed";
+  version = "1.2";
+
+  src = fetchurl {
+    url = "http://sed.sourceforge.net/local/games/arkanoid.sed";
+    hash = "sha256-NzqlTdr8jT1O7OPTShdaFfeZsNKyjjIU6vyb6zz8wno=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 "$src" "$out/share/arkanoid-sed/arkanoid.sed"
+
+    makeWrapper ${gnused}/bin/sed "$out/bin/arkanoid-sed" \
+      --add-flags "-nf $out/share/arkanoid-sed/arkanoid.sed" \
+      --run 'if [ -t 0 ]; then printf "Press ENTER to start\n" >&2; fi'
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    output="$(printf "\n1\nq\n" | "$out/bin/arkanoid-sed")"
+    grep -Fq "Welcome to the SED Arkanoid" <<<"$output"
+    ! grep -Fq "there is no" <<<"$output"
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Arkanoid game written in SED";
+    homepage = "https://aurelio.net/projects/sedarkanoid/";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "arkanoid-sed";
+    maintainers = with lib.maintainers; [ Zaczero ];
+    platforms = lib.platforms.all;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+}
