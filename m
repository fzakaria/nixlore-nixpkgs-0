From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timemachine: drop
Date: Thu, 13 Aug 2026 17:02:34 +0000
Message-ID: <552351.patch.d6f51fdcbbe2@nixpkgs.nixlore.dev>
In-Reply-To: <552351@nixpkgs.nixlore.dev>
References: <552351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552351/commits/d6f51fdcbbe2162d9ae20f79c99384b6a104d3b7
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

timemachine has a hard dependency on GTK 2, which is being removed from
nixpkgs. upstream also does not seem particularly active, with most
commits over five years ago, so this is unlikely to change:
https://github.com/swh/timemachine/commits/master.
---
 pkgs/by-name/ti/timemachine/package.nix | 46 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/ti/timemachine/package.nix

diff --git a/pkgs/by-name/ti/timemachine/package.nix b/pkgs/by-name/ti/timemachine/package.nix
deleted file mode 100644
index 72f4afa55e41..000000000000
--- a/pkgs/by-name/ti/timemachine/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf,
-  automake,
-  pkg-config,
-  gtk2,
-  libjack2,
-  libsndfile,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "timemachine";
-  version = "0.3.4";
-  src = fetchFromGitHub {
-    owner = "swh";
-    repo = "timemachine";
-    rev = "v${finalAttrs.version}";
-    sha256 = "16fgyw6jnscx9279dczv72092dddghwlp53rkfw469kcgvjhwx0z";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    autoconf
-    automake
-  ];
-  buildInputs = [
-    gtk2
-    libjack2
-    libsndfile
-  ];
-
-  preConfigure = "./autogen.sh";
-
-  env.NIX_LDFLAGS = "-lm";
-
-  meta = {
-    description = "JACK audio recorder";
-    homepage = "http://plugin.org.uk/timemachine/";
-    license = lib.licenses.lgpl2;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.nico202 ];
-    mainProgram = "timemachine";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dfa8982076c3..ccbe99fcf680 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2422,6 +2422,7 @@ mapAliases {
   tibia = throw "'tibia' has been removed from nixpkgs due to being broken and unmaintained"; # Added 2026-05-16
   ticpp = throw "'ticpp' has been removed due to being unmaintained"; # Added 2025-09-10
   tidb = throw "TiDB has been removed because of hard dependency on TiKV which is challenging to package"; # Added 2026-05-03
+  timemachine = throw "'timemachine' has been removed as it depended on the deprecated GTK 2 engine"; # Added 2026-08-13
   timescaledb = throw "'timescaledb' has been removed. Use 'postgresqlPackages.timescaledb' instead."; # Added 2025-07-19
   tinyxml2 = throw "The 'tinyxml2' alias has been removed, use 'tinyxml' for https://sourceforge.net/projects/tinyxml/ or 'tinyxml-2' for https://github.com/leethomason/tinyxml2"; # Added 2025-10-11
   tkcvs = throw "'tkcvs' has been renamed to/replaced by 'tkrev'"; # Converted to throw 2025-10-27
