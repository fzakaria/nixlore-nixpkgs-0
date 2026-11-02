From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mg: replace with mg-troglobit
Date: Mon, 02 Nov 2026 09:04:38 +0000
Message-ID: <582150.patch.34066ebe5da7@nixpkgs.nixlore.dev>
In-Reply-To: <582150@nixpkgs.nixlore.dev>
References: <582150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582150/commits/34066ebe5da7456c9fcf0f02c8aec711cf96f7e3
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version of mg has been unmaintained for a few years now, switching
to a newer better maintained version feels more sensible.
---
 doc/release-notes/rl-2611.section.md |  2 ++
 pkgs/by-name/mg/mg/package.nix       | 46 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 3 files changed, 3 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/mg/mg/package.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index ee4ff562face..cbe9a50e7a7c 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -120,6 +120,8 @@
 
 - `hurl` has been updated to `8.x.x` which has some breaking changes. See [upstream changelog](https://github.com/Orange-OpenSource/hurl/releases/tag/8.0.0) for details.
 
+- `mg` has been replaced by `mg-troglobit`, which is a more actively maintained portable version of the mg(1) text editor.
+
 - `amtterm` has been updated to 1.8. `amtterm` and `amtider` now connect with TLS on port 16995 by default, and verify the certificate only when given `-C <cacert>`. Use `-P` to connect without TLS on port 16994 as before, for AMT that doesn't have TLS configured. AMT accepts only TLS from CSME 16.1 on. `amttool` no longer verifies certificates for HTTPS connections.
 
 - The existing `wasm32-wasi` target has become `wasm32-wasip1` and `pkgsCross.wasi32` has become `pkgsCross.wasm32-wasip1`, aligning with LLVM's nomenclature. Aliases are in place and old forms will continue to be parsed but there might be some breakage if you're relying on the exact form of these (e.g., in sysroot paths).
diff --git a/pkgs/by-name/mg/mg/package.nix b/pkgs/by-name/mg/mg/package.nix
deleted file mode 100644
index 778bfe86b032..000000000000
--- a/pkgs/by-name/mg/mg/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  ncurses,
-  buildPackages,
-}:
-
-stdenv.mkDerivation {
-  pname = "mg";
-  version = "7.3-unstable-2024-06-04";
-
-  src = fetchFromGitHub {
-    owner = "ibara";
-    repo = "mg";
-    rev = "4d4abcfc793554dbd4effdba8a3cc28ce2654c33";
-    hash = "sha256-+sp8Edu5UWv73TCNVZTeH5rl2Q5XarYrlTYHuQsroVs=";
-  };
-
-  postPatch = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
-    substituteInPlace configure --replace "./conftest" "echo"
-  '';
-
-  enableParallelBuilding = true;
-
-  makeFlags = [
-    "PKG_CONFIG=${buildPackages.pkg-config}/bin/${buildPackages.pkg-config.targetPrefix}pkg-config"
-  ];
-
-  installPhase = ''
-    install -m 555 -Dt $out/bin mg
-    install -m 444 -Dt $out/share/man/man1 mg.1
-  '';
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ ncurses ];
-
-  meta = {
-    description = "Micro GNU/emacs, a portable version of the mg maintained by the OpenBSD team";
-    homepage = "https://man.openbsd.org/OpenBSD-current/man1/mg.1";
-    license = lib.licenses.publicDomain;
-    mainProgram = "mg";
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index cfdd153165d2..138172b5f732 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1804,6 +1804,7 @@ mapAliases {
   metaBuildEnv = throw "'metaBuildEnv' has been removed, due to it being ancient unmaintained software"; # Added 2026-02-11
   meteo = throw "'meteo' has been removed as it was unmaintained and depends on deprecated webkitgtk_4_0"; # Added 2025-10-09
   metersLv2 = warnAlias "'metersLv2' has been renamed to 'meters-lv2'" meters-lv2; # Added 2026-02-08
+  mg = warnAlias "'mg' has been renamed to/replaced by 'mg-troglobit'" mg-troglobit; # Added 2026-11-02
   mhddfs = throw "'mhddfs' has been removed because upstream marked it as unmaintained on 2015-03-17. Consider using 'mergerfs' as potential alternative"; # Added 2026-05-31
   microcodeAmd = throw "'microcodeAmd' has been renamed to/replaced by 'microcode-amd'"; # Converted to throw 2025-10-27
   microcodeIntel = throw "'microcodeIntel' has been renamed to/replaced by 'microcode-intel'"; # Converted to throw 2025-10-27
