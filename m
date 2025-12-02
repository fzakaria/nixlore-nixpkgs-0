From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] spectrojack: drop
Date: Tue, 02 Dec 2025 23:37:28 +0000
Message-ID: <467307.patch.b1b913e4d658@nixpkgs.nixlore.dev>
In-Reply-To: <467307@nixpkgs.nixlore.dev>
References: <467307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467307/commits/b1b913e4d6585d2aae047f0e2d9a138a2430886e
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spectrojack/package.nix | 48 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 pkgs/by-name/sp/spectrojack/package.nix

diff --git a/pkgs/by-name/sp/spectrojack/package.nix b/pkgs/by-name/sp/spectrojack/package.nix
deleted file mode 100644
index f31420ac81eb..000000000000
--- a/pkgs/by-name/sp/spectrojack/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  libjack2,
-  fftwFloat,
-  gtk2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "spectrojack";
-  version = "0.4.1";
-
-  src = fetchurl {
-    url = "http://sed.free.fr/spectrojack/${pname}-${version}.tar.gz";
-    sha256 = "1kiwx0kag7kq7rhg0bvckfm8r7pqmbk76ppa39cq2980jb5v8rfp";
-  };
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    libjack2
-    fftwFloat
-    gtk2
-  ];
-  configurePhase = ''
-    runHook preConfigure
-
-    sed -i 's/.*home.*/#&/' ./Makefile
-    substituteInPlace ./Makefile \
-      --replace "/usr/share" "$out/usr/share"
-
-    runHook postConfigure
-  '';
-  installPhase = ''
-    install -Dm755 spectrojack $out/bin/spectrojack
-    install -Dm644 spectrojack_icon.svg $out/usr/share/spectrojack/icon.svg
-    install -Dm644 -t $out/usr/share/spectrojack/colormaps colormaps/*
-  '';
-
-  meta = {
-    description = "Little spectrogram/audiogram/sonogram/whatever for JACK";
-    homepage = "http://sed.free.fr/spectrojack";
-    license = lib.licenses.publicDomain;
-    maintainers = with lib.maintainers; [ sleexyz ];
-    platforms = with lib.platforms; linux;
-    mainProgram = "spectrojack";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 13bb1ef0156f..4c31045ea85c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1658,6 +1658,7 @@ mapAliases {
   spago = spago-legacy; # Added 2025-09-23, pkgs.spago should become spago@next which hasn't been packaged yet
   spark2014 = throw "'spark2014' has been renamed to/replaced by 'gnatprove'"; # Converted to throw 2025-10-27
   sparkle = throw "'sparkle' has been removed because upstream repository source code has been deleted"; # Added 2025-12-29
+  spectrojack = throw "'spectrojack' was remove due to lack of upstream maintenance and relying on gtk2"; # Added 2025-12-02
   speed_dreams = speed-dreams; # Added 2026-01-19
   spidermonkey_91 = throw "'spidermonkey_91 is EOL since 2022/09"; # Added 2025-08-26
   spoof = throw "'spoof' has been removed, as it is broken with the latest MacOS versions and is unmaintained upstream"; # Added 2025-11-14
