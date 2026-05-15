From: "Jaiden Riordan" <me@jaiden.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] flatbuddy: init at unstable-2026-05-14
Date: Fri, 15 May 2026 19:27:59 +0000
Message-ID: <520605.patch.69a87705c5de@nixpkgs.nixlore.dev>
In-Reply-To: <520605@nixpkgs.nixlore.dev>
References: <520605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520605/commits/69a87705c5decd4e889ebc0a4c500c8193d6e8dd
X-GitHub-Login: nothingneko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatbuddy/package.nix | 59 +++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/fl/flatbuddy/package.nix

diff --git a/pkgs/by-name/fl/flatbuddy/package.nix b/pkgs/by-name/fl/flatbuddy/package.nix
new file mode 100644
index 000000000000..c5c03225aa3b
--- /dev/null
+++ b/pkgs/by-name/fl/flatbuddy/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  yq-go,
+  jq,
+  flatpak,
+  flatpak-builder,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "flatbuddy";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "tulilirockz";
+    repo = "flatbuddy";
+    rev = "297d2c22574c200c987eef1b0ab33933fd1bfe8b";
+    hash = "sha256-bbmCUplmonDy7G5FrTmy7rFDiA1hUwkXOufqxDhKlKg=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 flatbuddy        $out/bin/flatbuddy
+    install -Dm755 flatbuddy-build   $out/bin/flatbuddy-build
+    install -Dm755 flatbuddy-exec    $out/bin/flatbuddy-exec
+    install -Dm755 flatbuddy-inspect $out/bin/flatbuddy-inspect
+    install -Dm755 flatbuddy-lint    $out/bin/flatbuddy-lint
+    install -Dm755 flatbuddy-track   $out/bin/flatbuddy-track
+    ln -s flatbuddy $out/bin/fb
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    for bin in flatbuddy flatbuddy-build flatbuddy-exec flatbuddy-inspect flatbuddy-lint flatbuddy-track; do
+      wrapProgram $out/bin/$bin \
+        --prefix PATH : ${lib.makeBinPath [ yq-go jq flatpak flatpak-builder ]}
+    done
+  '';
+
+  meta = {
+    description = "Flatpak development swiss army knife";
+    longDescription = ''Flatpak development swiss army knife: Build, develop, update and debug flatpak applications easier.'';
+    homepage = "https://github.com/tulilirockz/flatbuddy";
+    changelog = "https://github.com/tulilirockz/flatbuddy/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ nothingneko ];
+    mainProgram = "flatbuddy";
+    platforms = lib.platforms.linux;
+  };
+})
