From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nasc: drop
Date: Wed, 08 Oct 2025 23:34:13 +0000
Message-ID: <450115.patch.2fcc5cdc5ec4@nixpkgs.nixlore.dev>
In-Reply-To: <450115@nixpkgs.nixlore.dev>
References: <450115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450115/commits/2fcc5cdc5ec4ff1ba27467123f0f8baa49854b64
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nasc/package.nix | 90 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 90 deletions(-)
 delete mode 100644 pkgs/by-name/na/nasc/package.nix

diff --git a/pkgs/by-name/na/nasc/package.nix b/pkgs/by-name/na/nasc/package.nix
deleted file mode 100644
index 5117945b556b..000000000000
--- a/pkgs/by-name/na/nasc/package.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  python3,
-  meson,
-  ninja,
-  vala,
-  gtk3,
-  glib,
-  pantheon,
-  gtksourceview,
-  libgee,
-  nix-update-script,
-  webkitgtk_4_0,
-  libqalculate,
-  intltool,
-  gnuplot,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "nasc";
-  version = "0.8.0";
-
-  src = fetchFromGitHub {
-    owner = "parnold-x";
-    repo = "nasc";
-    tag = version;
-    sha256 = "02b9a59a9fzsb6nn3ycwwbcbv04qfzm6x7csq2addpzx5wak6dd8";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    glib # post_install.py
-    gtk3 # post_install.py
-    intltool # for libqalculate
-    meson
-    ninja
-    pkg-config
-    python3
-    vala
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    gtksourceview
-    libgee
-    pantheon.granite
-    webkitgtk_4_0
-    # We add libqalculate's runtime dependencies because nasc has it as a modified subproject.
-  ]
-  ++ libqalculate.buildInputs
-  ++ libqalculate.propagatedBuildInputs;
-
-  postPatch = ''
-    chmod +x meson/post_install.py
-    patchShebangs meson/post_install.py
-
-    # patch subproject. same code in libqalculate expression
-    substituteInPlace subprojects/libqalculate/libqalculate/Calculator-plot.cc \
-      --replace 'commandline = "gnuplot"' 'commandline = "${gnuplot}/bin/gnuplot"' \
-      --replace '"gnuplot - ' '"${gnuplot}/bin/gnuplot - '
-    substituteInPlace subprojects/libqalculate/libqalculate/meson.build \
-      --replace "link_with: 'libqalculate_lib_static'" "link_with: libqalculate_lib_static"
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    description = "Do maths like a normal person, designed for elementary OS";
-    longDescription = ''
-      It’s an app where you do maths like a normal person. It lets you
-      type whatever you want and smartly figures out what is math and
-      spits out an answer on the right pane. Then you can plug those
-      answers in to future equations and if that answer changes, so does
-      the equations it’s used in.
-    '';
-    homepage = "https://github.com/parnold-x/nasc";
-    teams = [ teams.pantheon ];
-    platforms = platforms.linux;
-    license = licenses.gpl3Plus;
-    mainProgram = "com.github.parnold_x.nasc";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 669fa9858d29..d1513908a3d1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1771,6 +1771,7 @@ mapAliases {
   n98-magerun = throw "n98-magerun doesn't support new PHP newer than 8.1"; # Added 2025-10-03
   namazu = throw "namazu has been removed, as it was broken"; # Added 2025-08-25
   nanoblogger = throw "nanoblogger has been removed as upstream stopped developement in 2013"; # Added 2025-09-10
+  nasc = throw "'nasc' has been removed as it was unmaintained and depends on deprecated webkitgtk_4_0"; # Added 2025-10-09
   ncdu_2 = ncdu; # Added 2022-07-22
   neardal = throw "neardal has been removed because it has been marked as broken since at least November 2024."; # Added 2025-09-29
   neocities-cli = neocities; # Added 2024-07-31
