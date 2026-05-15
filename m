From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marble-shell-theme: drop
Date: Fri, 15 May 2026 23:32:38 +0000
Message-ID: <520656.patch.44cbd0ade62f@nixpkgs.nixlore.dev>
In-Reply-To: <520656@nixpkgs.nixlore.dev>
References: <520656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520656/commits/44cbd0ade62fda67301d6cb9a5e466822e5883eb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ma/marble-shell-theme/package.nix | 58 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 58 deletions(-)
 delete mode 100644 pkgs/by-name/ma/marble-shell-theme/package.nix

diff --git a/pkgs/by-name/ma/marble-shell-theme/package.nix b/pkgs/by-name/ma/marble-shell-theme/package.nix
deleted file mode 100644
index a6a8e80d42c9..000000000000
--- a/pkgs/by-name/ma/marble-shell-theme/package.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  python3,
-  gnome-shell,
-  dconf,
-  writableTmpDirAsHomeHook,
-  colors ? [ "all" ], # Default to install all available colors
-  additionalInstallationTweaks ? [ ], # Additional installation tweaks
-}:
-
-assert lib.assertMsg (colors != [ ]) "The `colors` list can not be empty";
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "marble-shell-theme";
-  version = "48.3.2";
-
-  src = fetchFromGitHub {
-    owner = "imarkoff";
-    repo = "Marble-shell-theme";
-    tag = finalAttrs.version;
-    hash = "sha256-EYQmtVq852YG4Pmk6Nj4RF+aZUJmIZwhegHIR+Xxu8A=";
-  };
-
-  nativeBuildInputs = [
-    python3
-    gnome-shell
-    dconf
-    writableTmpDirAsHomeHook
-  ];
-
-  postPatch = ''
-    substituteInPlace scripts/config.py \
-      --replace-fail "~/.themes" ".themes"
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    python install.py ${
-      lib.escapeShellArgs (map (color: "--${color}") colors)
-    } ${lib.escapeShellArgs additionalInstallationTweaks}
-    mkdir -p $out/share
-    cp -r .themes $out/share/themes
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Shell theme for GNOME DE";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    homepage = "https://github.com/imarkoff/Marble-shell-theme";
-    changelog = "https://github.com/imarkoff/Marble-shell-theme/releases/tag/${finalAttrs.version}";
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ce7143892a57..8378eb26d92b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1368,6 +1368,7 @@ mapAliases {
   makeOverridable = warnAlias "'makeOverridable' has been removed from pkgs, use `lib.makeOverridable` instead" lib.makeOverridable; # Added 2025-10-30
   manaplus = throw "manaplus has been removed, as it was broken"; # Added 2025-08-25
   manrope = throw "'manrope' has been removed because its source has been pulled"; # Added 2025-12-20
+  marble-shell-theme = throw "'marble-shell-theme' has been removed due to lack of upstream maintenance."; # Added 2026-05-15
   mariadb-client = throw "mariadb-client has been renamed to mariadb.client"; # Converted to throw 2025-10-26
   marwaita-manjaro = throw "'marwaita-manjaro' has been renamed to/replaced by 'marwaita-teal'"; # Converted to throw 2025-10-27
   marwaita-peppermint = throw "'marwaita-peppermint' has been renamed to/replaced by 'marwaita-red'"; # Converted to throw 2025-10-27
