From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orchis-kde: init at 0-unstable-2025-10-18
Date: Mon, 22 Dec 2025 05:28:50 +0000
Message-ID: <473177.patch.8ce6321bd8f9@nixpkgs.nixlore.dev>
In-Reply-To: <473177@nixpkgs.nixlore.dev>
References: <473177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473177/commits/8ce6321bd8f9590792d59eabbfca60dd8469f3df
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orchis-kde/package.nix | 78 ++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/or/orchis-kde/package.nix

diff --git a/pkgs/by-name/or/orchis-kde/package.nix b/pkgs/by-name/or/orchis-kde/package.nix
new file mode 100644
index 000000000000..448ccb068d1b
--- /dev/null
+++ b/pkgs/by-name/or/orchis-kde/package.nix
@@ -0,0 +1,78 @@
+{
+  fetchFromGitHub,
+  jdupes,
+  kdePackages,
+  lib,
+  nix-update-script,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "orchis-kde";
+  version = "0-unstable-2025-10-18";
+
+  src = fetchFromGitHub {
+    owner = "vinceliuice";
+    repo = "Orchis-kde";
+    rev = "b2a96919eee40264e79db402b915f926436100ad";
+    hash = "sha256-mO1AVrnXNdg3Rftj0cQWef/RrBgSDy5kaMHagwKywEo=";
+  };
+
+  outputs = [
+    "out"
+    "sddm"
+  ];
+
+  nativeBuildInputs = [
+    jdupes
+  ];
+
+  dontWrapQtApps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    # Do installation
+    mkdir -p $out/share/aurorae/themes
+    cp -r aurorae/* $out/share/aurorae/themes/
+
+    mkdir -p $out/share/color-schemes
+    cp -r color-schemes/* $out/share/color-schemes/
+
+    mkdir -p $out/share/Kvantum
+    cp -r Kvantum/* $out/share/Kvantum/
+
+    mkdir -p $out/share/plasma
+    cp -r plasma/* $out/share/plasma/
+
+    mkdir -p $out/share/wallpapers
+    cp -r wallpaper/* $out/share/wallpapers
+
+    mkdir -p $sddm/share/sddm/themes
+    cp -r sddm/6.0/Orchis $sddm/share/sddm/themes/
+
+    # Replace duplicated files with symlinks
+    jdupes --quiet --link-soft --recurse $out/share
+    jdupes --quiet --link-soft --recurse $sddm/share
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    # Propagate SDDM theme dependencies to user env
+    mkdir -p $sddm/nix-support
+
+    printWords ${kdePackages.breeze-icons} ${kdePackages.libplasma} ${kdePackages.plasma-workspace} \
+      >> $sddm/nix-support/propagated-user-env-packages
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Materia Design theme for KDE Plasma desktop";
+    homepage = "https://github.com/vinceliuice/Orchis-kde";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ starryreverie ];
+  };
+}
