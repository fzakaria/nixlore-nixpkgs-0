From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] apfelgrid: remove
Date: Tue, 23 Dec 2025 18:47:34 +0000
Message-ID: <473642.patch.c5857438a66e@nixpkgs.nixlore.dev>
In-Reply-To: <473642@nixpkgs.nixlore.dev>
References: <473642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473642/commits/c5857438a66e1b6e87a28346a823b462829b2303
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apfelgrid/package.nix | 43 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/ap/apfelgrid/package.nix

diff --git a/pkgs/by-name/ap/apfelgrid/package.nix b/pkgs/by-name/ap/apfelgrid/package.nix
deleted file mode 100644
index 6f8a593af1ac..000000000000
--- a/pkgs/by-name/ap/apfelgrid/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  apfel,
-  applgrid,
-  lhapdf,
-  root,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "apfelgrid";
-  version = "1.0.1";
-
-  src = fetchFromGitHub {
-    owner = "nhartland";
-    repo = "APFELgrid";
-    tag = "v${version}";
-    sha256 = "0l0cyxd00kmb5aggzwsxg83ah0qiwav0shbxkxwrz3dvw78n89jk";
-  };
-
-  nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [
-    apfel
-    applgrid
-    lhapdf
-    root
-    zlib
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "Ultra-fast theory predictions for collider observables";
-    mainProgram = "apfelgrid-config";
-    license = lib.licenses.mit;
-    homepage = "https://nhartland.github.io/APFELgrid/";
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ veprbl ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 172e174bb804..de81f543645c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -303,6 +303,7 @@ mapAliases {
   apacheAnt = throw "'apacheAnt' has been renamed to/replaced by 'ant'"; # Converted to throw 2025-10-27
   apacheKafka_3_7 = throw "apacheKafka_2_8 through _3_8 have been removed from nixpkgs as outdated"; # Added 2025-09-27
   apacheKafka_3_8 = throw "apacheKafka_2_8 through _3_8 have been removed from nixpkgs as outdated"; # Added 2025-09-27
+  afelgrid = throw "'apfelgrid' have been removed"; # Added 2025-12-23
   apple-sdk_11 = throw "apple-sdk_11 was removed as Nixpkgs no longer supports macOS 11; see the 25.11 release notes"; # Added 2025-05-10
   apple-sdk_12 = throw "apple-sdk_12 was removed as Nixpkgs no longer supports macOS 12; see the 25.11 release notes"; # Added 2025-05-10
   apple-sdk_13 = throw "apple-sdk_13 was removed as Nixpkgs no longer supports macOS 13; see the 25.11 release notes"; # Added 2025-05-10
