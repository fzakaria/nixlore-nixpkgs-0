From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thedesk: drop
Date: Wed, 02 Sep 2026 12:49:02 +0000
Message-ID: <559127.patch.d92f4250fe41@nixpkgs.nixlore.dev>
In-Reply-To: <559127@nixpkgs.nixlore.dev>
References: <559127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559127/commits/d92f4250fe4129e686894c8edb9a33935b853b56
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thedesk/package.nix | 71 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 71 deletions(-)
 delete mode 100644 pkgs/by-name/th/thedesk/package.nix

diff --git a/pkgs/by-name/th/thedesk/package.nix b/pkgs/by-name/th/thedesk/package.nix
deleted file mode 100644
index 8fce33592f55..000000000000
--- a/pkgs/by-name/th/thedesk/package.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  dpkg,
-  autoPatchelfHook,
-  makeWrapper,
-  alsa-lib,
-  gtk3,
-  libxshmfence,
-  libgbm,
-  libGL,
-  musl,
-  nss,
-  systemd,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "thedesk";
-  version = "25.4.0";
-
-  src = fetchurl {
-    url = "https://github.com/cutls/thedesk-next/releases/download/v${finalAttrs.version}/thedesk-next_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-O+rsTZpm70KuGcCxAt7G75vIZseF03repNOxzoczr24=";
-  };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    dpkg
-    makeWrapper
-  ];
-
-  buildInputs = [
-    alsa-lib
-    gtk3
-    libgbm
-    libGL
-    libxshmfence
-    musl
-    nss
-  ];
-
-  runtimeDependencies = [ systemd ];
-
-  installPhase = ''
-    runHook preInstall
-
-    substituteInPlace usr/share/applications/thedesk-next.desktop \
-      --replace-fail "/opt/TheDesk/thedesk-next" "thedesk"
-    cp --recursive usr $out
-    mkdir $out/libexec $out/bin
-    cp --recursive opt/TheDesk $out/libexec/thedesk
-    ln --symbolic $out/libexec/thedesk/thedesk-next $out/bin/thedesk
-
-    runHook postInstall
-  '';
-
-  preFixup = ''
-    patchelf --add-needed libGL.so.1 $out/libexec/thedesk/thedesk-next
-  '';
-
-  meta = {
-    description = "Mastodon/Misskey Client for PC";
-    homepage = "https://thedesk.top";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.gpl3Only;
-    maintainers = [ ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "thedesk";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bdeaa6d5d848..93259ca12a60 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2464,6 +2464,7 @@ mapAliases {
   tezos-rust-libs = throw "ligo has been removed from nixpkgs for lack of maintenance"; # Added 2025-06-03
   tf2pulumi = throw "'tf2pulumi' has been removed because upstream removed the repo. Consider using https://github.com/pulumi/pulumi-converter-terraform instead"; # Added 2025-12-21
   tfplugindocs = throw "'tfplugindocs' has been renamed to/replaced by 'terraform-plugin-docs'"; # Converted to throw 2025-10-27
+  thedesk = throw "'thedesk' has been removed due to lack of maintence and vendoring an EOL Electron version."; # Added 2025-09-02
   thefuck = throw "'thefuck' has been removed due to lack of maintenance upstream and incompatible with python 3.12+. Consider using 'pay-respects' instead"; # Added 2025-05-30
   theLoungePlugins = throw "'theLoungePlugins' has been removed due to only containing throws"; # Added 2025-09-25
   theme-jade1 = throw "'theme-jade1' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
