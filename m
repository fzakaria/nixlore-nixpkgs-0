From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iconpack-jade: fix build
Date: Sun, 18 Oct 2026 17:34:29 +0000
Message-ID: <575676.patch.5a31fad36496@nixpkgs.nixlore.dev>
In-Reply-To: <575676@nixpkgs.nixlore.dev>
References: <575676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575676/commits/5a31fad3649661840021183b72f882c2f087dbda
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream (unmaintained since 2021) ships 115 symlinks to icons that
are not part of the repository, which fails noBrokenSymlinks. Delete
them before the icon caches are generated.

Assisted-by: claude-opus-5-5
---
 pkgs/by-name/ic/iconpack-jade/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ic/iconpack-jade/package.nix b/pkgs/by-name/ic/iconpack-jade/package.nix
index 80c79eaa46be..5cd4c6c50652 100644
--- a/pkgs/by-name/ic/iconpack-jade/package.nix
+++ b/pkgs/by-name/ic/iconpack-jade/package.nix
@@ -29,6 +29,9 @@ stdenvNoCC.mkDerivation rec {
     mkdir -p $out/share/icons
     cp -a Jade* $out/share/icons
 
+    # Upstream (unmaintained since 2021) ships symlinks to icons that don't exist
+    find $out/share/icons -xtype l -delete
+
     for theme in $out/share/icons/*; do
       gtk-update-icon-cache $theme
     done
