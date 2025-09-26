From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zotify: drop
Date: Fri, 26 Sep 2025 16:48:15 +0000
Message-ID: <446400.patch.8114a64f05d2@nixpkgs.nixlore.dev>
In-Reply-To: <446400@nixpkgs.nixlore.dev>
References: <446400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446400/commits/8114a64f05d208a3ff2dcf777baea2b91f37079f
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotify/package.nix | 46 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/zo/zotify/package.nix

diff --git a/pkgs/by-name/zo/zotify/package.nix b/pkgs/by-name/zo/zotify/package.nix
deleted file mode 100644
index d0f825f91367..000000000000
--- a/pkgs/by-name/zo/zotify/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  fetchFromGitHub,
-  python3Packages,
-  lib,
-}:
-python3Packages.buildPythonApplication {
-  pname = "zotify";
-  version = "0.6.13";
-
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "zotify-dev";
-    repo = "zotify";
-    # repository has no version tags
-    # https://github.com/zotify-dev/zotify/issues/124
-    rev = "5da27d32a1f522e80a3129c61f939b1934a0824a";
-    hash = "sha256-KA+Q4sk+riaFTybRQ3aO5lgPg4ECZE6G+By+x2uP/VM=";
-  };
-
-  build-system = [ python3Packages.setuptools ];
-
-  pythonRelaxDeps = [ "protobuf" ];
-
-  dependencies = with python3Packages; [
-    ffmpy
-    music-tag
-    pillow
-    tabulate
-    tqdm
-    librespot
-    pwinput
-    protobuf
-  ];
-
-  pythonImportsCheck = [ "zotify" ];
-
-  meta = {
-    description = "Fast and customizable music and podcast downloader";
-    homepage = "https://github.com/zotify-dev/zotify";
-    changelog = "https://github.com/zotify-dev/zotify/blob/main/CHANGELOG.md";
-    license = lib.licenses.zlib;
-    mainProgram = "zotify";
-    maintainers = with lib.maintainers; [ bwkam ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0883d004bc7e..1d697493573c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2760,6 +2760,7 @@ mapAliases {
   zinc = zincsearch; # Added 2023-05-28
   zint = zint-qt; # Added 2025-05-15
   zombietrackergps = throw "'zombietrackergps' has been dropped, as it depends on KDE Gear 5 and is unmaintained"; # Added 2025-08-20
+  zotify = throw "zotify has been removed due to lack of upstream maintenance"; # Added 2025-09-26
   zplugin = throw "'zplugin' has been renamed to/replaced by 'zinit'"; # Converted to throw 2024-10-17
   zk-shell = throw "zk-shell has been removed as it was broken and unmaintained"; # Added 2024-08-10
   zkg = throw "'zkg' has been replaced by 'zeek'"; # Added 2023-10-20
