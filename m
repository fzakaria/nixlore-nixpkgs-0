From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rar2fs: drop
Date: Tue, 19 May 2026 12:20:41 +0000
Message-ID: <521915.patch.bb98ccf552f4@nixpkgs.nixlore.dev>
In-Reply-To: <521915@nixpkgs.nixlore.dev>
References: <521915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521915/commits/bb98ccf552f4c262d0bb8d605b6b97d10135b0e9
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rar2fs/package.nix | 47 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/ra/rar2fs/package.nix

diff --git a/pkgs/by-name/ra/rar2fs/package.nix b/pkgs/by-name/ra/rar2fs/package.nix
deleted file mode 100644
index ad84f6f2699c..000000000000
--- a/pkgs/by-name/ra/rar2fs/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  fuse2,
-  unrar,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "rar2fs";
-  version = "1.29.7";
-
-  src = fetchFromGitHub {
-    owner = "hasse69";
-    repo = "rar2fs";
-    rev = "v${version}";
-    sha256 = "sha256-iYlmNtaJZrnsNNNlaoV1Vu6PHrHIr/glhgs3784JCm4=";
-  };
-
-  postPatch = ''
-    substituteInPlace get-version.sh \
-      --replace "which echo" "echo"
-  '';
-
-  nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [
-    fuse2
-    unrar
-  ];
-
-  configureFlags = [
-    "--with-unrar=${unrar.src}/unrar"
-    "--disable-static-unrar"
-  ];
-
-  meta = {
-    description = "FUSE file system for reading RAR archives";
-    homepage = "https://hasse69.github.io/rar2fs/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      kraem
-      wegank
-    ];
-    platforms = with lib.platforms; linux ++ freebsd;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9c834c5feb27..9f2207f8588e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1825,6 +1825,7 @@ mapAliases {
   railway-travel = throw "'railway-travel' has been renamed to/replaced by 'diebahn'"; # Converted to throw 2025-10-27
   rambox-pro = throw "'rambox-pro' has been renamed to/replaced by 'rambox'"; # Converted to throw 2025-10-27
   rapidjson-unstable = throw "'rapidjson-unstable' has been renamed to/replaced by 'rapidjson'"; # Converted to throw 2025-10-27
+  rar2fs = throw "'rar2fs' has been removed as it is unmaintained, and depends on the unmaintained fuse2 library"; # Added 2026-05-19
   react-static = throw "'react-static' has been removed due to lack of maintenance upstream"; # Added 2025-11-04
   recurseIntoAttrs = warnAlias "'recurseIntoAttrs' has been removed from pkgs, use `lib.recurseIntoAttrs` instead" lib.recurseIntoAttrs; # Added 2025-10-30
   redict = throw "'redict' has been removed due to lack of nixpkgs maintenance and a slow upstream development pace. Consider using 'valkey'."; # Added 2025-10-16
