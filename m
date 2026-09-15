From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpaste: Configure update script
Date: Tue, 15 Sep 2026 08:35:24 +0000
Message-ID: <563510.patch.8351205c92cb@nixpkgs.nixlore.dev>
In-Reply-To: <563510@nixpkgs.nixlore.dev>
References: <563510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563510/commits/8351205c92cbbe8a29fbf4e5496e5905675b08c5
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpaste/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gp/gpaste/package.nix b/pkgs/by-name/gp/gpaste/package.nix
index 3935301cd1b7..2060367540c0 100644
--- a/pkgs/by-name/gp/gpaste/package.nix
+++ b/pkgs/by-name/gp/gpaste/package.nix
@@ -15,6 +15,7 @@
   pkg-config,
   vala,
   desktop-file-utils,
+  directoryListingUpdater,
   wrapGAppsHook3,
 }:
 
@@ -78,6 +79,8 @@ stdenv.mkDerivation (finalAttrs: {
       --subst-var-by typelibDir "${placeholder "out"}/lib/girepository-1.0"
   '';
 
+  passthru.updateScript = directoryListingUpdater { pname = "GPaste"; };
+
   meta = {
     homepage = "https://github.com/Keruspe/GPaste";
     changelog = "https://github.com/Keruspe/GPaste/blob/v${finalAttrs.version}/NEWS";
