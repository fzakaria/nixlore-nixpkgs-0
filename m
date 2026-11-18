From: "Mr.Banana Egg" <183596302+Mr-Banana-Egg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk-nocsd: add update script
Date: Wed, 18 Nov 2026 07:55:14 +0000
Message-ID: <589801.patch.fdeb9c07eac5@nixpkgs.nixlore.dev>
In-Reply-To: <589801@nixpkgs.nixlore.dev>
References: <589801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589801/commits/fdeb9c07eac591ad9b08d12b1f65721637168c28
X-GitHub-Login: Mr-Banana-Egg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtk-nocsd/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gt/gtk-nocsd/package.nix b/pkgs/by-name/gt/gtk-nocsd/package.nix
index abb7c41fe844..b79ef0c7107f 100644
--- a/pkgs/by-name/gt/gtk-nocsd/package.nix
+++ b/pkgs/by-name/gt/gtk-nocsd/package.nix
@@ -6,6 +6,7 @@
   patchelf,
   pkg-config,
   fetchFromGitea,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -50,6 +51,8 @@ stdenv.mkDerivation rec {
       "$out/lib/libgtk-nocsd.so.0"
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "LD_PRELOAD library to disable CSD in GTK3/4, LibHandy, and LibAdwaita apps";
     homepage = "https://codeberg.org/MorsMortium/GTK-NoCSD";
