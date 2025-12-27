From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] debian-patches.sh: fix lib prefix in url
Date: Sat, 27 Dec 2025 09:00:42 +0000
Message-ID: <474522.patch.d3d1d787767a@nixpkgs.nixlore.dev>
In-Reply-To: <474522@nixpkgs.nixlore.dev>
References: <474522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474522/commits/d3d1d787767a9264d234c26861b6c5077b3557ae
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/debian-patches.sh | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/maintainers/scripts/debian-patches.sh b/maintainers/scripts/debian-patches.sh
index 1f021c224c3a..5e73ffa9c9a9 100755
--- a/maintainers/scripts/debian-patches.sh
+++ b/maintainers/scripts/debian-patches.sh
@@ -8,9 +8,16 @@ DEB_URL=https://sources.debian.org/data/main
 declare -a deb_patches
 mapfile -t deb_patches < $1
 
-# First letter
-deb_prefix="${deb_patches[0]:0:1}"
-prefix="${DEB_URL}/${deb_prefix}/${deb_patches[0]}/debian/patches"
+pkgname="${deb_patches[0]}"
+# See https://sources.debian.org/data/main/ for patterns of prefixes
+if [[ $pkgname == lib* ]]; then
+    sub_prefix="${pkgname:3:1}"
+    deb_prefix="lib${sub_prefix}"
+else
+    deb_prefix="${pkgname:0:1}"
+fi
+
+prefix="${DEB_URL}/${deb_prefix}/${pkgname}/debian/patches"
 
 if [[ -n "$2" ]]; then
     exec 1> $2
