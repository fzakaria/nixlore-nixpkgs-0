From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] publii: drop
Date: Thu, 17 Sep 2026 15:00:01 +0000
Message-ID: <564247.patch.ae9bc3e68a2d@nixpkgs.nixlore.dev>
In-Reply-To: <564247@nixpkgs.nixlore.dev>
References: <564247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564247/commits/ae9bc3e68a2d3f7fe2eed6876b0f3a330c730757
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/publii/package.nix | 112 -----------------------------
 pkgs/top-level/aliases.nix         |   1 +
 2 files changed, 1 insertion(+), 112 deletions(-)
 delete mode 100644 pkgs/by-name/pu/publii/package.nix

diff --git a/pkgs/by-name/pu/publii/package.nix b/pkgs/by-name/pu/publii/package.nix
deleted file mode 100644
index 2351c5c7a1f0..000000000000
--- a/pkgs/by-name/pu/publii/package.nix
+++ /dev/null
@@ -1,112 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  autoPatchelfHook,
-  makeShellWrapper,
-  wrapGAppsHook3,
-  alsa-lib,
-  at-spi2-atk,
-  at-spi2-core,
-  atk,
-  cairo,
-  cups,
-  dbus,
-  expat,
-  glib,
-  glibc,
-  gtk3,
-  libsecret,
-  libgbm,
-  musl,
-  nss,
-  pango,
-  udev,
-  xdg-utils,
-  libx11,
-  libxcb,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "publii";
-  version = "0.47.9";
-
-  src = fetchurl {
-    url = "https://getpublii.com/download/Publii-${finalAttrs.version}.deb";
-    hash = "sha256-bYlmnA8F3vGY1wGwUn/Ziv9v8KgmQ3WwUbvy4f1NaFI=";
-  };
-
-  dontConfigure = true;
-  dontBuild = true;
-  dontWrapGApps = true;
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    makeShellWrapper
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    alsa-lib
-    at-spi2-atk
-    at-spi2-core
-    atk
-    cairo
-    cups
-    dbus
-    expat
-    glib
-    glibc
-    gtk3
-    libsecret
-    libgbm
-    musl
-    nss
-    pango
-    libx11
-    libxcb
-  ];
-
-  unpackPhase = ''
-    ar p $src data.tar.xz | tar xJ
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-
-    mv usr/share $out
-    substituteInPlace $out/share/applications/Publii.desktop \
-      --replace-fail 'Exec=/opt/Publii/Publii' 'Exec=Publii'
-
-    mv opt $out
-
-    runHook postInstall
-  '';
-
-  preFixup = ''
-    makeWrapper $out/opt/Publii/Publii $out/bin/Publii \
-      "''${gappsWrapperArgs[@]}" \
-      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}
-  '';
-
-  meta = {
-    description = "Static Site CMS with GUI to build privacy-focused SEO-friendly website";
-    mainProgram = "Publii";
-    longDescription = ''
-      Creating a website doesn't have to be complicated or expensive. With Publii, the most
-      intuitive static site CMS, you can create a beautiful, safe, and privacy-friendly website
-      quickly and easily; perfect for anyone who wants a fast, secure website in a flash.
-    '';
-    homepage = "https://getpublii.com";
-    license = lib.licenses.gpl3Only;
-    maintainers = [
-    ];
-    platforms = [ "x86_64-linux" ];
-    knownVulnerabilities = [
-      "Electron 41 is EOL"
-    ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ee05c69451f4..fb2a182d600e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2131,6 +2131,7 @@ mapAliases {
   proxysql = throw "'proxysql' has been removed because it was unmaintained within nixpkgs"; # Added 2026-09-08
   pscid = throw "'pscid' has been removed because it was unmaintained upstream"; # Added 2025-12-12
   psi = throw "'psi' has been removed as it depended on EOL qt5 webengine. Consider moving to psi-plus, a somewhat more maintained fork."; # Added 2026-04-15
+  publii = throw "'publii' has been removed due to lack of maintence in nixpkgs and using an EOL Electron"; # Added 2026-09-17
   pulp = throw "'pulp' has been removed because it was unmaintained upstream"; # Added 2025-12-12
   puppet = warnAlias "'puppet' has been replaced by 'openvox'" openvox; # Added 2026-07-07
   purescript-psa = throw "'purescript-psa' has been removed because it was unmaintained within nixpkgs"; # Added 2025-12-12
