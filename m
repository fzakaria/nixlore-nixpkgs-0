From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uradvd: remove
Date: Wed, 09 Dec 2026 11:22:31 +0000
Message-ID: <599788.patch.cf3e70a02d81@nixpkgs.nixlore.dev>
In-Reply-To: <599788@nixpkgs.nixlore.dev>
References: <599788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599788/commits/cf3e70a02d819ffea8017ea8c2bdbc53edd9576a
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a leaf package, the sole maintainer believes it is likely to see
very low usage, and it's non-trivial to get the source to build in a way
that is both deterministic and compatible with the upstream project's
desires.

https://github.com/NixOS/nixpkgs/pull/598551#issuecomment-7548245608
---
 pkgs/by-name/ur/uradvd/package.nix | 47 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/ur/uradvd/package.nix

diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix
deleted file mode 100644
index 71a0729b5541..000000000000
--- a/pkgs/by-name/ur/uradvd/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  gitMinimal,
-  uradvd,
-  versionCheckHook,
-}:
-
-stdenv.mkDerivation {
-  pname = "uradvd";
-  version = "r26-1e64364d";
-
-  src = fetchFromGitHub {
-    owner = "freifunk-gluon";
-    repo = "uradvd";
-    rev = "1e64364d323acb8c71285a6fb85d384334e7007d";
-    deepClone = true;
-    hash = "sha256-+MDhBuCPJ/dcKw4/z4PnXXGoNomIz/0QI32XfLR6fK0=";
-  };
-
-  nativeBuildInputs = [
-    gitMinimal
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D --mode=0755 uradvd -t "$out/bin"
-
-    runHook postInstall
-  '';
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-
-  meta = {
-    description = "Tiny IPv6 Router Advertisement Daemon";
-    homepage = "https://github.com/freifunk-gluon/uradvd";
-    license = lib.licenses.bsd2;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ aiyion ];
-    mainProgram = "uradvd";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d00132f793ca..82627bb65f77 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2889,6 +2889,7 @@ mapAliases {
   unixODBCDrivers = warnAlias "'unixODBCDrivers' has been renamed to 'unixodbcDrivers'" unixodbcDrivers; # Added 2026-02-12
   unrar_6 = throw "'unrar_6' has been renamed to/replaced by 'unrar'"; # Added 2026-03-11
   unzoo = throw "'unzoo' has been removed since it is unmaintained upstream and doesn't compile with newer versions of GCC anymore"; # Removed 2025-05-24
+  uradvd = throw "'uradvd' has been removed at its maintainer's request due to packaging difficulties"; # Added 2026-12-09
   ustream-ssl-wolfssl = throw "'ustream-ssl-wolfssl' has been removed, use 'ustream-ssl' or 'ustream-ssl-mbedtls'"; # Added 2026-03-29
   usync = throw "'usync' has been removed as it is unused and unmaintained upstream"; # Added 2025-12-18
   util-linuxCurses = throw "'util-linuxCurses' has been renamed to/replaced by 'util-linux'"; # Converted to throw 2025-10-27
