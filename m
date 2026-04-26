From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/44] polonium: drop
Date: Sun, 26 Apr 2026 12:57:04 +0000
Message-ID: <513691.patch.3a96d19f78b9@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/3a96d19f78b9fe8d08f318c338e242451b0571a8
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polonium/package.nix | 59 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 59 deletions(-)
 delete mode 100644 pkgs/by-name/po/polonium/package.nix

diff --git a/pkgs/by-name/po/polonium/package.nix b/pkgs/by-name/po/polonium/package.nix
deleted file mode 100644
index 3b817fa47fca..000000000000
--- a/pkgs/by-name/po/polonium/package.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildNpmPackage,
-  libsForQt5,
-}:
-
-# how to update:
-# 1. check out the tag for the version in question
-# 2. run `prefetch-npm-deps package-lock.json`
-# 3. update npmDepsHash with the output of the previous step
-
-buildNpmPackage rec {
-  pname = "polonium";
-  version = "1.0rc";
-
-  src = fetchFromGitHub {
-    owner = "zeroxoneafour";
-    repo = "polonium";
-    rev = "v" + version;
-    hash = "sha256-AdMeIUI7ZdctpG/kblGdk1DBy31nDyolPVcTvLEHnNs=";
-  };
-
-  npmDepsHash = "sha256-kaT3Uyq+/JkmebakG9xQuR4Kjo7vk6BzI1/LffOj/eo=";
-
-  dontConfigure = true;
-
-  # the installer does a bunch of stuff that fails in our sandbox, so just build here and then we
-  # manually do the install
-  buildFlags = [
-    "res"
-    "src"
-  ];
-
-  nativeBuildInputs = with libsForQt5; [ plasma-framework ];
-
-  dontNpmBuild = true;
-
-  dontWrapQtApps = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    plasmapkg2 --install pkg --packageroot $out/share/kwin/scripts
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Auto-tiler that uses KWin 6.0+ tiling functionality";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      peterhoeg
-      kotatsuyaki
-      HeitorAugustoLN
-    ];
-    inherit (libsForQt5.plasma-framework.meta) platforms;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 80663e0accc7..73e248dfe62c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1696,6 +1696,7 @@ mapAliases {
   pocket-updater-utility = throw "'pocket-updater-utility' has been renamed to/replaced by 'pupdate'"; # Converted to throw 2025-10-27
   podofo010 = throw "'podofo010' has been renamed to/replaced by 'podofo_0_10'"; # Converted to throw 2025-10-27
   polipo = throw "'polipo' has been removed as it is unmaintained upstream"; # Added 2025-05-18
+  polonium = throw "'polonium' has been removed, as Plasma 5 has reached end of life."; # Added 2026-05-01
   polypane = throw "'polypane' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-06-25
   poppler_utils = throw "'poppler_utils' has been renamed to/replaced by 'poppler-utils'"; # Converted to throw 2025-10-27
   popura = throw "'popura' is abandoned upstream and in nixpkgs and has been removed"; # Added 2026-01-15
