From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trayer: drop
Date: Wed, 07 Oct 2026 11:12:18 +0000
Message-ID: <571276.patch.238cd1422cef@nixpkgs.nixlore.dev>
In-Reply-To: <571276@nixpkgs.nixlore.dev>
References: <571276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571276/commits/238cd1422cef9b7564e15b602b5f388ce8af6f4c
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trayer/package.nix | 52 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/tr/trayer/package.nix

diff --git a/pkgs/by-name/tr/trayer/package.nix b/pkgs/by-name/tr/trayer/package.nix
deleted file mode 100644
index 74ee6da93b97..000000000000
--- a/pkgs/by-name/tr/trayer/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  gdk-pixbuf,
-  gtk2,
-  fetchpatch,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "trayer";
-  version = "1.1.8";
-
-  src = fetchFromGitHub {
-    owner = "sargon";
-    repo = "trayer-srg";
-    rev = "${pname}-${version}";
-    sha256 = "1mvhwaqa9bng9wh3jg3b7y8gl7nprbydmhg963xg0r076jyzv0cg";
-  };
-
-  postPatch = ''
-    patchShebangs configure
-  '';
-
-  patches = [
-    # Adding missing arg in function declaration
-    (fetchpatch {
-      name = "fix_function_dec.patch";
-      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/x11-misc/trayer-srg/files/trayer-srg-1.1.8-fix-define.patch?id=94ae89d1b044c24138d5c8903df68e9654a5462f";
-      hash = "sha256-LighVaBDePheBO+dWG6JHhm/Y6sxdtvTrBar8VrPRH4=";
-    })
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    gdk-pixbuf
-    gtk2
-  ];
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  meta = {
-    homepage = "https://github.com/sargon/trayer-srg";
-    license = lib.licenses.mit;
-    description = "Lightweight GTK2-based systray for UNIX desktop";
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ pSub ];
-    mainProgram = "trayer";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b4a8d28b051d..3619ce6d3dbf 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2628,6 +2628,7 @@ mapAliases {
   transmission_4-qt5 = lib.warnOnInstantiate "'transmission_4-qt5' has been removed in favour of 'transmission_4-qt'" transmission_4-qt; # Added 2026-06-25
   transmission_4-qt6 = lib.warnOnInstantiate "'transmission_4-qt6' has been renamed to 'transmission_4-qt'" transmission_4-qt; # Added 2026-06-25
   travis = throw "'travis' has been removed because upstream has stopped maintaining it, and it contains dependencies with security vulnerabilities."; # Added 2026-02-14
+  trayer = throw "'trayer' has been removed as it depended on the deprecated GTK2 engine."; # Added 2026-10-07
   treefmt2 = throw "'treefmt2' has been renamed to/replaced by 'treefmt'"; # Converted to throw 2025-10-27
   tremor = throw "'tremor' has been removed because it is unmaintained"; # Added 2026-08-27
   tremor-language-server = throw "'tremor-language-server' has been removed because it is unmaintained"; # Added 2025-11-17
