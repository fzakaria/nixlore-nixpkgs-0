From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpacpi-bat: drop
Date: Thu, 22 Oct 2026 19:51:12 +0000
Message-ID: <577513.patch.94240dd2f3e9@nixpkgs.nixlore.dev>
In-Reply-To: <577513@nixpkgs.nixlore.dev>
References: <577513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577513/commits/94240dd2f3e905e049f8a2b906300b12581ee100
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpacpi-bat/package.nix | 43 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/tp/tpacpi-bat/package.nix

diff --git a/pkgs/by-name/tp/tpacpi-bat/package.nix b/pkgs/by-name/tp/tpacpi-bat/package.nix
deleted file mode 100644
index de5f86b1ba8c..000000000000
--- a/pkgs/by-name/tp/tpacpi-bat/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  perl,
-  kmod,
-  coreutils,
-}:
-
-# Requires the acpi_call kernel module in order to run.
-stdenv.mkDerivation (finalAttrs: {
-  pname = "tpacpi-bat";
-  version = "3.2";
-
-  src = fetchFromGitHub {
-    owner = "teleshoes";
-    repo = "tpacpi-bat";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-9XnvVNdgB5VeI3juZfc8N5weEyULXuqu1IDChZfQqFk=";
-  };
-
-  buildInputs = [ perl ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp tpacpi-bat $out/bin
-  '';
-
-  postPatch = ''
-    substituteInPlace tpacpi-bat \
-      --replace modprobe ${kmod}/bin/modprobe \
-      --replace cat ${coreutils}/bin/cat
-  '';
-
-  meta = {
-    maintainers = [ lib.maintainers.orbekk ];
-    platforms = lib.platforms.linux;
-    description = "Tool to set battery charging thresholds on Lenovo Thinkpad";
-    homepage = "https://github.com/teleshoes/tpacpi-bat";
-    mainProgram = "tpacpi-bat";
-    license = lib.licenses.gpl3Plus;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8b823e8238ce..d10300a7d5a1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2647,6 +2647,7 @@ mapAliases {
   tor-browser-bundle-bin = throw "'tor-browser-bundle-bin' has been renamed to/replaced by 'tor-browser'"; # Converted to throw 2025-10-27
   tora = throw "'tora' has been removed due to outdated KF5 dependencies."; # Added 2026-05-01
   torrent7z = throw "torrent7z is unmaintained and used a p7zip version from 2009. Consider using p7zip with the arguments to remove entropy instead"; # added 2026-05-09
+  tpacpi-bat = throw "'tpacpi-bat' has been removed because it was superseded by the thinkpad_acpi kernel module."; # Added 2026-10-22
   tpm-luks = throw "'tpm-luks' has been removed due to a lack of maintenance"; # Added 2026-07-27
   tracker = throw "'tracker' has been renamed to/replaced by 'tinysparql'"; # Converted to throw 2025-10-27
   tracker-miners = throw "'tracker-miners' has been renamed to/replaced by 'localsearch'"; # Converted to throw 2025-10-27
