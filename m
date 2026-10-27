From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/43] pcsx2: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:55 +0000
Message-ID: <579597.patch.2b118129c4e0@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/2b118129c4e07f8e2a643f39b6887c4a8bd6f695
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/pc/pcsx2/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
index 82c9c8b0226c..8d7caed54dab 100644
--- a/pkgs/by-name/pc/pcsx2/package.nix
+++ b/pkgs/by-name/pc/pcsx2/package.nix
@@ -117,6 +117,11 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     install -Dm644 $src/pcsx2-qt/resources/icons/AppIcon64.png $out/share/icons/hicolor/64x64/apps/PCSX2.png
     install -Dm644 $src/.github/workflows/scripts/linux/pcsx2-qt.desktop $out/share/applications/PCSX2.desktop
+    install -Dm644 $src/.github/workflows/scripts/linux/pcsx2-qt.metainfo.xml.in $out/share/metainfo/net.pcsx2.PCSX2.metainfo.xml
+    # The release date comes from git, which is not available here
+    substituteInPlace $out/share/metainfo/net.pcsx2.PCSX2.metainfo.xml \
+      --replace-fail '<release version="@GIT_VERSION@" date="@GIT_DATE@" />' "" \
+      --replace-fail '@GIT_HASH@' '${finalAttrs.src.tag}'
 
     zip -jq $out/share/PCSX2/resources/patches.zip ${pcsx2_patches}/patches/*
     strip-nondeterminism $out/share/PCSX2/resources/patches.zip
