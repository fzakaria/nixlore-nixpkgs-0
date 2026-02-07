From: "Alyaman Massarani" <alyaman.maasarani@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nunito: init at 0-unstable-2025-02-26
Date: Sat, 07 Feb 2026 17:31:04 +0000
Message-ID: <488020.patch.9db0a083048f@nixpkgs.nixlore.dev>
In-Reply-To: <488020@nixpkgs.nixlore.dev>
References: <488020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488020/commits/9db0a083048f9c7896953b763657d73d3a907913
X-GitHub-Login: AlyamanMas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nunito/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/nu/nunito/package.nix

diff --git a/pkgs/by-name/nu/nunito/package.nix b/pkgs/by-name/nu/nunito/package.nix
new file mode 100644
index 000000000000..772f0762ed74
--- /dev/null
+++ b/pkgs/by-name/nu/nunito/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "nunito";
+  version = "0-unstable-2025-02-26";
+
+  src = fetchFromGitHub {
+    owner = "googlefonts";
+    repo = "nunito";
+    rev = "8c6a9bb9732545b9ed53f29ec5e1ab0ff53c4e6f";
+    hash = "sha256-m276Gnkwpd+MjHo4mPU1RBcTs34puao7Wi+OOEuTuI0=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 fonts/variable/*.ttf -t $out/share/fonts/truetype/Nunito
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Nunito is a well balanced sans serif typeface superfamily";
+    longDescription = ''
+      Nunito is a well balanced sans serif typeface superfamily, with 2 versions: The project began with Nunito, created by Vernon Adams as a rounded terminal sans serif for display typography. Jacques Le Bailly extended it to a full set of weights, and an accompanying regular non-rounded terminal version, Nunito Sans.
+    '';
+    homepage = "https://fonts.google.com/specimen/Nunito";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.alyamanmas ];
+  };
+}
