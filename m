From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbsd.makefs: limit platforms to OpenBSD and Linux
Date: Fri, 04 Dec 2026 00:04:55 +0000
Message-ID: <597265.patch.1a2a9758183d@nixpkgs.nixlore.dev>
In-Reply-To: <597265@nixpkgs.nixlore.dev>
References: <597265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597265/commits/1a2a9758183d8516bd9a51f5071fc1ba4facd5e4
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/makefs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/makefs/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/makefs/package.nix
index dbbff2975a88..bf55902dd9dc 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/makefs/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/makefs/package.nix
@@ -13,5 +13,5 @@ mkDerivation {
     ln -s $BSDSRCDIR $BSDSRCDIR/usr.sbin/makefs/include/bsdroot
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I$BSDSRCDIR/usr.sbin/makefs/include"
   '';
-  meta.platforms = lib.platforms.all;
+  meta.platforms = lib.platforms.openbsd ++ lib.platforms.linux;
 }
