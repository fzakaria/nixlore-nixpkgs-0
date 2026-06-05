From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 9pfs: drop
Date: Fri, 05 Jun 2026 15:21:40 +0000
Message-ID: <528469.patch.d77d9a1100f9@nixpkgs.nixlore.dev>
In-Reply-To: <528469@nixpkgs.nixlore.dev>
References: <528469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528469/commits/d77d9a1100f97f785ddf5188fe2249499bfd9cae
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_9/_9pfs/package.nix | 46 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/_9/_9pfs/package.nix

diff --git a/pkgs/by-name/_9/_9pfs/package.nix b/pkgs/by-name/_9/_9pfs/package.nix
deleted file mode 100644
index 201e4cd2ef1d..000000000000
--- a/pkgs/by-name/_9/_9pfs/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  fuse,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "9pfs";
-  version = "0.6";
-
-  src = fetchFromGitHub {
-    owner = "ftrvxmtrx";
-    repo = "9pfs";
-    tag = finalAttrs.version;
-    sha256 = "sha256-zJ1H5UfnTqGWCPt24Pi+Fr3K04wUiPVUmx1AH2sjXmM=";
-  };
-
-  postPatch = ''
-    substituteInPlace Makefile --replace-fail "pkg-config" "$PKG_CONFIG"
-  '';
-
-  makeFlags = [
-    "BIN=$(out)/bin"
-    "MAN=$(out)/share/man/man1"
-  ];
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ fuse ];
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = {
-    homepage = "https://github.com/ftrvxmtrx/9pfs";
-    description = "FUSE-based client of the 9P network filesystem protocol";
-    mainProgram = "9pfs";
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-    license = with lib.licenses; [
-      lpl-102
-      bsd2
-    ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 461179a42573..edbd8224b1df 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -261,6 +261,7 @@ mapAliases {
 
   _0verkill = throw "'_0verkill' has been removed due to lack of maintenance"; # Added 2025-08-27
   _1password = throw "'_1password' has been renamed to/replaced by '_1password-cli'"; # Converted to throw 2025-10-27
+  _9pfs = throw "'9pfs' was removed as it is unmaintained and depends on fuse2, which is deprecated";
   _86Box = warnAlias "'_86Box' has been renamed to '_86box'" _86box; # Added 2026-02-08
   _86Box-with-roms = warnAlias "'_86Box-with-roms' has been renamed to '_86box-with-roms'" _86box-with-roms; # Added 2026-02-08
   _2048-cli = throw "'_2048-cli' has been removed due to archived upstream. Consider using '_2048-in-terminal' instead."; # Added 2025-06-07
