From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] libreoffice-collabora: use tag in update script
Date: Sat, 21 Mar 2026 22:14:05 +0000
Message-ID: <502046.patch.fb080599db21@nixpkgs.nixlore.dev>
In-Reply-To: <502046@nixpkgs.nixlore.dev>
References: <502046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502046/commits/fb080599db21eeb73cc4868ed14919586a4923fe
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/update.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/office/libreoffice/update.sh b/pkgs/applications/office/libreoffice/update.sh
index a6f5536972b7..1adc41b25803 100755
--- a/pkgs/applications/office/libreoffice/update.sh
+++ b/pkgs/applications/office/libreoffice/update.sh
@@ -83,6 +83,7 @@ case $variant in
     rev=$(grep --perl-regexp --only-matching --max-count=1 \
         '\Krefs/tags/cp-\d+\.\d+\.\d+-\d+$' <<< "$all_tags")
     full_version=${rev#refs/tags/cp-}
+    tag=${rev#refs/tags/}
     echoerr full version is $full_version
     echo \"$full_version\" > version.nix
 
@@ -98,7 +99,7 @@ case $variant in
         echo "{ fetchgit, ... }:" > $t.nix
         echo "fetchgit {" >> $t.nix
         echo "  url = \"$(jq -r '.url' <<< "$prefetch_output")\";" >> $t.nix
-        echo "  rev = \"$rev\";" >> $t.nix
+        echo "  tag = \"$tag\";" >> $t.nix
         echo "  hash = \"$(jq -r '.hash' <<< "$prefetch_output")\";" >> $t.nix
         echo "}" >> "$t.nix"
     done
