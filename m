From: "Matias Zwinger" <matias@zwinger.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] posy-cursors-hyprcursor: init at 1.3
Date: Sun, 27 Jul 2025 14:02:47 +0000
Message-ID: <428842.patch.37056151a93a@nixpkgs.nixlore.dev>
In-Reply-To: <428842@nixpkgs.nixlore.dev>
References: <428842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428842/commits/37056151a93aaa063ceb72d4979ea784b86ac03a
X-GitHub-Login: mk3z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../po/posy-cursors-hyprcursor/package.nix    | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/po/posy-cursors-hyprcursor/package.nix

diff --git a/pkgs/by-name/po/posy-cursors-hyprcursor/package.nix b/pkgs/by-name/po/posy-cursors-hyprcursor/package.nix
new file mode 100644
index 000000000000..f083851ffebf
--- /dev/null
+++ b/pkgs/by-name/po/posy-cursors-hyprcursor/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  hyprcursor,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "posy-cursors-hyprcursor";
+  version = "1.3";
+
+  src = fetchFromGitHub {
+    owner = "Morxemplum";
+    repo = "posys-cursor-scalable";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tbNMFTam2msn3z+COLr/CWXEVIuLR/6o/uaNF3kzs38=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ hyprcursor ];
+
+  buildPhase = ''
+    runHook preBuild
+    hyprcursor-util --create hyprcursor_themes/white
+    hyprcursor-util --create hyprcursor_themes/black
+    hyprcursor-util --create hyprcursor_themes/mono
+    hyprcursor-util --create hyprcursor_themes/mono_black
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/icons
+    cp -r hyprcursor_themes/theme_* $out/share/icons
+    cd $out/share/icons
+    for dir in theme_*; do mv "$dir" "''${dir#theme_}"; done
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Posy's Improved Cursors for Hyprcursor";
+    homepage = "https://github.com/Morxemplum/posys-cursor-scalable";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.cc-by-nc-40;
+    maintainers = with lib.maintainers; [ mkez ];
+  };
+})
