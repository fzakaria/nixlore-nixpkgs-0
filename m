From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grepm: drop
Date: Thu, 24 Sep 2026 17:14:16 +0000
Message-ID: <566581.patch.f33235fb8227@nixpkgs.nixlore.dev>
In-Reply-To: <566581@nixpkgs.nixlore.dev>
References: <566581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566581/commits/f33235fb82274cae92e516354443822b22dded41
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grepm/package.nix | 43 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/gr/grepm/package.nix

diff --git a/pkgs/by-name/gr/grepm/package.nix b/pkgs/by-name/gr/grepm/package.nix
deleted file mode 100644
index 13dc609c4a79..000000000000
--- a/pkgs/by-name/gr/grepm/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  perlPackages,
-  mutt,
-}:
-
-stdenv.mkDerivation {
-  pname = "grepm";
-  version = "0.6";
-
-  src = fetchurl {
-    url = "http://www.barsnick.net/sw/grepm";
-    sha256 = "0ppprhfw06779hz1b10qvq62gsw73shccsav982dyi6xmqb6jqji";
-  };
-
-  dontUnpack = true;
-
-  buildInputs = [
-    perlPackages.grepmail
-    mutt
-  ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp -a $src $out/bin/grepm
-    chmod +x $out/bin/grepm
-    sed -i \
-      -e "s:^grepmail:${perlPackages.grepmail}/bin/grepmail:" \
-      -e "s:^\( *\)mutt:\1${mutt}/bin/mutt:" \
-      $out/bin/grepm
-  '';
-
-  meta = {
-    description = "Wrapper for grepmail utilizing mutt";
-    homepage = "https://www.barsnick.net/sw/grepm.html";
-    license = lib.licenses.free;
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.romildo ];
-    mainProgram = "grepm";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a3122d2a50de..09d0e8614e6e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1095,6 +1095,7 @@ mapAliases {
   graphia = throw "'graphia' has been removed due to being unmaintained and broken"; # Added 2026-05-05
   graphite-gtk-theme = throw "'graphite-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   graphite-kde-theme = throw "'graphite-kde-theme' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
+  grepm = throw "'grepm' has been removed as it was unmaintained"; # Added 2026-09-20
   grig = throw "'grig' has been removed as it depended on the deprecated GTK 2 engine."; # Added 2026-08-14
   gringo = throw "'gringo' has been renamed to/replaced by 'clingo'"; # Converted to throw 2025-10-27
   grip = throw "'grip' has been removed because it depended on the deprecated GTK2 engine."; # Added 2026-07-30
