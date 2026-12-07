From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joplin-desktop: pin Electron 43
Date: Mon, 07 Dec 2026 09:00:32 +0000
Message-ID: <598659.patch.0050143ccee0@nixpkgs.nixlore.dev>
In-Reply-To: <598659@nixpkgs.nixlore.dev>
References: <598659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598659/commits/0050143ccee0dd69527b2dc4237337abac1bd9ae
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/jo/joplin-desktop/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index 2cffd4c71970..825bd6bb495e 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -13,7 +13,7 @@
   cairo,
   pixman,
   libsecret,
-  electron,
+  electron_43,
   xcbuild,
   buildPackages,
   callPackage,
@@ -28,6 +28,10 @@
 let
   yarn-berry = yarn-berry_4;
 
+  # The `clipboard` module is inaccessible starting from Electron 44:
+  # https://github.com/laurent22/joplin/issues/17288
+  electron = electron_43;
+
   releaseData = lib.importJSON ./release-data.json;
 in
 
