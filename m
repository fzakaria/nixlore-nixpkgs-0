From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/48] uboot: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:42 +0000
Message-ID: <573073.patch.c35dd4df3ee1@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/c35dd4df3ee19792ba2b0adddd19238fe78fb4a2
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 00bdd76af1c6..49bf594414b5 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -100,7 +100,7 @@ let
           bison
           flex
           installShellFiles
-          (buildPackages.python3.withPackages (p: [
+          (python3.withPackages (p: [
             p.libfdt
             p.setuptools # for pkg_resources
             p.pyelftools
