From: "den.aspects.pol" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] honk: drop
Date: Thu, 16 Apr 2026 09:17:53 +0000
Message-ID: <510538.patch.4946eeab07cd@nixpkgs.nixlore.dev>
In-Reply-To: <510538@nixpkgs.nixlore.dev>
References: <510538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510538/commits/4946eeab07cdd31024f722fc3b3c139e3d0e2681
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/honk/package.nix | 65 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 65 deletions(-)
 delete mode 100644 pkgs/by-name/ho/honk/package.nix

diff --git a/pkgs/by-name/ho/honk/package.nix b/pkgs/by-name/ho/honk/package.nix
deleted file mode 100644
index 48afc4e2c7c4..000000000000
--- a/pkgs/by-name/ho/honk/package.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchurl,
-  sqlite,
-  installShellFiles,
-  nixosTests,
-}:
-buildGoModule (finalAttrs: {
-  pname = "honk";
-  version = "1.5.2";
-
-  src = fetchurl {
-    url = "https://humungus.tedunangst.com/r/honk/d/honk-${finalAttrs.version}.tgz";
-    hash = "sha256-7dIui+VMHn916yMdhqN6Pk2P/s0vvXzVKFsTZ5wp12A=";
-  };
-  vendorHash = null;
-
-  buildInputs = [
-    sqlite
-  ];
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  subPackages = [ "." ];
-
-  # This susbtitution is not mandatory. It is only existing to have something
-  # working out of the box. This value can be overridden by the user, by
-  # providing the `-viewdir` parameter in the command line.
-  postPatch = ''
-    substituteInPlace main.go --replace-fail \
-      "var viewDir = \".\"" \
-      "var viewDir = \"$out/share/honk\""
-  '';
-
-  postInstall = ''
-    mkdir -p $out/share/honk
-    mkdir -p $out/share/doc/honk
-
-    mv docs/{,honk-}intro.1
-    mv docs/{,honk-}hfcs.1
-    mv docs/{,honk-}vim.3
-    mv docs/{,honk-}activitypub.7
-
-    installManPage docs/honk.1 docs/honk.3 docs/honk.5 docs/honk.8 \
-      docs/honk-intro.1 docs/honk-hfcs.1 docs/honk-vim.3 docs/honk-activitypub.7
-    mv docs/{*.html,*.txt,*.jpg,*.png} $out/share/doc/honk
-    mv views $out/share/honk
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) honk;
-  };
-
-  meta = {
-    changelog = "https://humungus.tedunangst.com/r/honk/v/v${finalAttrs.version}/f/docs/changelog.txt";
-    description = "ActivityPub server with minimal setup and support costs";
-    homepage = "https://humungus.tedunangst.com/r/honk";
-    license = lib.licenses.isc;
-    mainProgram = "honk";
-    maintainers = with lib.maintainers; [ huyngo ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 70202bb4c2eb..438c24141cef 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1150,6 +1150,7 @@ mapAliases {
   hiPrio = warnAlias "'hiPrio' has been removed from pkgs, use `lib.hiPrio` instead" lib.hiPrio; # Added 2025-10-30
   hiraeth = throw "hiraeth has been removed due to being unmaintained upstream";
   hobbes = throw "hobbes has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-20
+  honk = throw "'honk' has been removed due to lack of maintenance upstream, and repository is now no longer existing"; # Added 2026-04-16
   hop = throw "'hop' has been removed due to lack of maintenance"; # Added 2025-11-08
   hors = throw "'hors' has been removed due to being unmaintained upstream"; # Added 2026-05-04
   hostPlatform = warnAlias "'hostPlatform' has been renamed to/replaced by 'stdenv.hostPlatform'" stdenv.hostPlatform; # Converted to warning 2025-10-28
