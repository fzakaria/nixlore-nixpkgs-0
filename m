From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fancy-motd: drop
Date: Thu, 03 Sep 2026 09:03:25 +0000
Message-ID: <559455.patch.0e019a18ec75@nixpkgs.nixlore.dev>
In-Reply-To: <559455@nixpkgs.nixlore.dev>
References: <559455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559455/commits/0e019a18ec754b91741e1001f74cb4adb96820b1
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Owner archived it: https://github.com/bcyran/fancy-motd
---
 pkgs/by-name/fa/fancy-motd/package.nix | 65 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 65 deletions(-)
 delete mode 100644 pkgs/by-name/fa/fancy-motd/package.nix

diff --git a/pkgs/by-name/fa/fancy-motd/package.nix b/pkgs/by-name/fa/fancy-motd/package.nix
deleted file mode 100644
index 9345d2e59ad2..000000000000
--- a/pkgs/by-name/fa/fancy-motd/package.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  bc,
-  curl,
-  figlet,
-  fortune,
-  gawk,
-  iproute2,
-  procps,
-}:
-
-stdenv.mkDerivation {
-  pname = "fancy-motd";
-  version = "0-unstable-2022-06-06";
-
-  src = fetchFromGitHub {
-    owner = "bcyran";
-    repo = "fancy-motd";
-    rev = "812c58f04f65053271f866f3797baa2eba7324f5";
-    sha256 = "sha256-O/euB63Dyj+NyfZK42egSEYwZhL8B0jCxSSDYoT4cpo=";
-  };
-
-  buildInputs = [
-    bc
-    curl
-    figlet
-    fortune
-    gawk
-    iproute2
-  ];
-
-  postPatch = ''
-    substituteInPlace motd.sh \
-      --replace 'BASE_DIR="$(dirname "$(readlink -f "$0")")"' "BASE_DIR=\"$out/lib\""
-
-    substituteInPlace modules/20-uptime \
-      --replace "uptime -p" "${procps}/bin/uptime -p"
-
-    # does not work on nixos
-    rm modules/41-updates
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D motd.sh $out/bin/motd
-
-    install -D framework.sh $out/lib/framework.sh
-    install -D config.sh.example $out/lib/config.sh
-    find modules -type f -exec install -D {} $out/lib/{} \;
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Fancy, colorful MOTD written in bash. Server status at a glance";
-    homepage = "https://github.com/bcyran/fancy-motd";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ rhoriguchi ];
-    platforms = lib.platforms.linux;
-    mainProgram = "motd";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 35cbb274e051..e8494e57a1be 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -802,6 +802,7 @@ mapAliases {
   fabs = throw "'fabs' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
   falcon = throw "'falcon' has been removed as it is unmaintained and depends on pcre, which is deprecated"; # Added 2026-06-16
   fancontrol-gui = throw "'fancontrol-gui' has been removed due to outdated KF5 dependencies"; # Added 2026-05-01
+  fancy-motd = throw "'fancy-motd' has been removed because upstream archived the project in September 2025."; # Added 2026-09-02
   fasd = throw "'fasd' has been removed because it was archived upstream"; # Added 2026-08-15
   fast-cli = throw "'fast-cli' has been removed because it was unmaintainable in nixpkgs"; # Added 2025-11-17
   fastfetchMinimal = warnAlias "'fastfetchMinimal' has been renamed to 'fastfetch-unwrapped'" fastfetch-unwrapped; # Added 2026-05-18
