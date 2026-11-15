From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ecwolf: use soundfont-fluid for MIDI
Date: Sun, 15 Nov 2026 17:03:18 +0000
Message-ID: <588669.patch.b154ba8277a2@nixpkgs.nixlore.dev>
In-Reply-To: <588669@nixpkgs.nixlore.dev>
References: <588669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588669/commits/b154ba8277a21d8ff4fd1bca6d1bf0ef522273d1
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecwolf/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ec/ecwolf/package.nix b/pkgs/by-name/ec/ecwolf/package.nix
index ba9c38cc29a6..c2141d076973 100644
--- a/pkgs/by-name/ec/ecwolf/package.nix
+++ b/pkgs/by-name/ec/ecwolf/package.nix
@@ -12,6 +12,7 @@
   makeWrapper,
   nix-update-script,
   pkg-config,
+  soundfont-fluid,
   versionCheckHook,
   writableTmpDirAsHomeHook,
   zlib,
@@ -34,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace tools/updaterevision/UpdateRevision.cmake \
       --replace-fail "<unknown version>" "${finalAttrs.src.tag}"
+    substituteInPlace src/id_sd.cpp \
+      --replace-fail "/usr/share/sounds/sf2/FluidR3_GM.sf2" "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2"
   '';
 
   nativeBuildInputs = [
