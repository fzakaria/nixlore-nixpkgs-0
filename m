From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxManualConfig: keep whole scripts dir following symlink
Date: Thu, 18 Sep 2025 23:15:12 +0000
Message-ID: <444161.patch.784aaeef6ccb@nixpkgs.nixlore.dev>
In-Reply-To: <444161@nixpkgs.nixlore.dev>
References: <444161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444161/commits/784aaeef6ccba91fdee5a4d22e9ce238c370dd9d
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/manual-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 41d23aa13240..6d47d1baa214 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -511,7 +511,7 @@ lib.makeOverridable (
           chmod u-w Makefile arch/"$arch"/Makefile*
 
           # Keep whole scripts dir
-          chmod u-w -R scripts
+          find -L scripts -type f -print0 | xargs -0 -r chmod u-w
 
           # Delete everything not kept
           find . -type f -perm -u=w -print0 | xargs -0 -r rm
