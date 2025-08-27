From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _0verkill: drop
Date: Wed, 27 Aug 2025 04:41:10 +0000
Message-ID: <437385.patch.5f6fc6489760@nixpkgs.nixlore.dev>
In-Reply-To: <437385@nixpkgs.nixlore.dev>
References: <437385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437385/commits/5f6fc6489760475a015887b146cd1005b96b3436
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No maintainer. The upstream project has not been updated for 15 years.
---
 pkgs/by-name/_0/_0verkill/package.nix | 43 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/_0/_0verkill/package.nix

diff --git a/pkgs/by-name/_0/_0verkill/package.nix b/pkgs/by-name/_0/_0verkill/package.nix
deleted file mode 100644
index 36858266a377..000000000000
--- a/pkgs/by-name/_0/_0verkill/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  gccStdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  xorgproto,
-  libX11,
-  libXpm,
-}:
-
-gccStdenv.mkDerivation {
-  pname = "0verkill";
-  version = "0-unstable-2011-01-13";
-
-  src = fetchFromGitHub {
-    owner = "hackndev";
-    repo = "0verkill";
-    rev = "522f11a3e40670bbf85e0fada285141448167968";
-    sha256 = "WO7PN192HhcDl6iHIbVbH7MVMi1Tl2KyQbDa9DWRO6M=";
-  };
-
-  nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [
-    libX11
-    xorgproto
-    libXpm
-  ];
-
-  configureFlags = [ "--with-x" ];
-
-  # The code needs an update for gcc-10:
-  #   https://github.com/hackndev/0verkill/issues/7
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
-  hardeningDisable = [ "all" ]; # Someday the upstream will update the code...
-
-  meta = {
-    homepage = "https://github.com/hackndev/0verkill";
-    description = "ASCII-ART bloody 2D action deathmatch-like game";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 58e7cf890438..61b5ccbe4529 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -371,6 +371,7 @@ mapAliases {
   forceSystem = system: _: (import self.path { localSystem = { inherit system; }; });
 
   ### _ ###
+  _0verkill = throw "'_0verkill' has been removed due to lack of maintenance"; # Added 2025-08-27
   _1password = lib.warnOnInstantiate "_1password has been renamed to _1password-cli to better follow upstream name usage" _1password-cli; # Added 2024-10-24
   _2048-cli = throw "'_2048-cli' has been removed due to archived upstream. Consider using '_2048-in-terminal' instead."; # Added 2025-06-07
   _2048-cli-curses = throw "'_2048-cli-curses' has been removed due to archived upstream. Consider using '_2048-in-terminal' instead."; # Added 2025-06-07
