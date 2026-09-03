From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redprl: drop
Date: Thu, 03 Sep 2026 06:30:45 +0000
Message-ID: <559391.patch.15d9be63f70e@nixpkgs.nixlore.dev>
In-Reply-To: <559391@nixpkgs.nixlore.dev>
References: <559391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559391/commits/15d9be63f70ea62d2376d84166ad44f60ce7503a
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream archived it: https://github.com/RedPRL/sml-redprl
---
 pkgs/by-name/re/redprl/package.nix | 43 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/re/redprl/package.nix

diff --git a/pkgs/by-name/re/redprl/package.nix b/pkgs/by-name/re/redprl/package.nix
deleted file mode 100644
index e7323cc39053..000000000000
--- a/pkgs/by-name/re/redprl/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  mlton,
-}:
-
-stdenv.mkDerivation {
-  pname = "redprl";
-  version = "unstable-2019-11-04";
-
-  src = fetchFromGitHub {
-    owner = "RedPRL";
-    repo = "sml-redprl";
-    rev = "c72190de76f7ed1cfbe1d2046c96e99ac5022b0c";
-    fetchSubmodules = true;
-    hash = "sha256-xrQT5o0bsIN+mCYUOz9iY4+j3HGROb1I6R2ADcLy8n4=";
-  };
-
-  buildInputs = [ mlton ];
-
-  postPatch = ''
-    patchShebangs ./script/
-  '';
-
-  buildPhase = ''
-    ./script/mlton.sh
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    mv ./bin/redprl $out/bin
-  '';
-
-  meta = {
-    description = "Proof assistant for Nominal Computational Type Theory";
-    mainProgram = "redprl";
-    homepage = "http://www.redprl.org/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ acowley ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 35cbb274e051..c270537410e7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2171,6 +2171,7 @@ mapAliases {
   redoc-cli = throw "'redoc-cli' been removed because it has been marked as broken since at least November 2024. Consider using 'redocly' instead."; # Added 2025-10-01
   redocly-cli = throw "'redocly-cli' has been renamed to/replaced by 'redocly'"; # Converted to throw 2025-10-27
   redpanda = throw "'redpanda' has been renamed to/replaced by 'redpanda-client'"; # Converted to throw 2025-10-27
+  redprl = throw "'redprl' has been removed because upstream archived it after development stopped in November 2019. Consider using 'ocamlPackages.cooltt' instead."; # Added 2026-09-02
   redshift-plasma-applet = throw "'redshift-plasma-applet' has been removed as it is obsolete and lacks maintenance upstream."; # Added 2025-11-09
   reiserfsprogs = throw "'reiserfsprogs' has been removed as ReiserFS has not been actively maintained for many years."; # Added 2025-11-13
   remarshal_0_17 = throw "'remarshal_0_17' has been removed because 'remarshal' supports YAML 1.1 with the `--to yaml-1.1` flag."; # added 2026-07-30
