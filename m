From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] materia-everforest-kvantum: init at 0-unstable-2024-01-22
Date: Wed, 15 Jul 2026 12:19:35 +0000
Message-ID: <542221.patch.71ed108393e8@nixpkgs.nixlore.dev>
In-Reply-To: <542221@nixpkgs.nixlore.dev>
References: <542221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542221/commits/71ed108393e83e27347858622906f716c9911fae
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/materia-everforest-kvantum/package.nix | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ma/materia-everforest-kvantum/package.nix

diff --git a/pkgs/by-name/ma/materia-everforest-kvantum/package.nix b/pkgs/by-name/ma/materia-everforest-kvantum/package.nix
new file mode 100644
index 000000000000..c3fe4d977271
--- /dev/null
+++ b/pkgs/by-name/ma/materia-everforest-kvantum/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "materia-everforest-kvantum";
+  version = "0-unstable-2024-01-22";
+
+  src = fetchFromGitHub {
+    owner = "binEpilo";
+    repo = "materia-everforest-kvantum";
+    rev = "391eb1d917dab900dc1ef16ffdff1a4546308ee4";
+    hash = "sha256-5ihKScPJMDU0pbeYtUx/UjC4J08/r40mAK7D+1TK6wA=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/Kvantum
+    cp -a MateriaEverforestDark $out/share/Kvantum
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Everforest theme for Kvantum";
+    homepage = "https://github.com/binEpilo/materia-everforest-kvantum";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.poz ];
+  };
+}
