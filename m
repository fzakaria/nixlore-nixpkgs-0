From: "Alyaman Massarani" <alyaman.maasarani@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nunito-sans: init at 0-unstable-2023-03-31
Date: Sat, 07 Feb 2026 17:31:05 +0000
Message-ID: <488020.patch.66f621bd07af@nixpkgs.nixlore.dev>
In-Reply-To: <488020@nixpkgs.nixlore.dev>
References: <488020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488020/commits/66f621bd07af83d7a3e3cd4d9e644a556ccd9b03
X-GitHub-Login: AlyamanMas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nunito-sans/package.nix | 39 +++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/nu/nunito-sans/package.nix

diff --git a/pkgs/by-name/nu/nunito-sans/package.nix b/pkgs/by-name/nu/nunito-sans/package.nix
new file mode 100644
index 000000000000..e863589a3864
--- /dev/null
+++ b/pkgs/by-name/nu/nunito-sans/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "nunito-sans";
+  version = "0-unstable-2023-03-31";
+
+  src = fetchFromGitHub {
+    owner = "googlefonts";
+    repo = "NunitoSans";
+    rev = "058bd7a2f33d6ad5ef1df985b3db403622016a8c";
+    hash = "sha256-JfEu/QJNs4zvlFiHxevLWFva+I48Cv5C0NZM0o7k7oo=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 fonts/variable/*.ttf -t $out/share/fonts/truetype/NunitoSans/variable
+    install -Dm644 fonts/ttf/*.ttf -t $out/share/fonts/truetype/NunitoSans/static
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Nunito is a well balanced sans serif typeface superfamily";
+    longDescription = ''
+      Nunito is a well balanced sans serif typeface superfamily, with 2 versions: The project began with Nunito, created by Vernon Adams as a rounded terminal sans serif for display typography. Jacques Le Bailly extended it to a full set of weights, and an accompanying regular non-rounded terminal version, Nunito Sans.
+
+      In February 2023, Nunito Sans has been upgraded to a variable font with four axes: ascenders high, optical size, width and weight. Cyrillic has been added and the language support expanded.
+    '';
+    homepage = "https://fonts.google.com/specimen/Nunito+Sans";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.alyamanmas ];
+  };
+}
