From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.huaweicloudsdk: update script permission
Date: Sat, 22 Aug 2026 08:47:40 +0000
Message-ID: <555332.patch.6cb1c4a7210d@nixpkgs.nixlore.dev>
In-Reply-To: <555332@nixpkgs.nixlore.dev>
References: <555332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555332/commits/6cb1c4a7210d339fa04f4d211eb6aa001722187d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/huaweicloudsdk/update.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 mode change 100644 => 100755 pkgs/development/python-modules/huaweicloudsdk/update.sh

diff --git a/pkgs/development/python-modules/huaweicloudsdk/update.sh b/pkgs/development/python-modules/huaweicloudsdk/update.sh
old mode 100644
new mode 100755
index 6c53e5068dc4..a0620fbbd534
--- a/pkgs/development/python-modules/huaweicloudsdk/update.sh
+++ b/pkgs/development/python-modules/huaweicloudsdk/update.sh
@@ -44,7 +44,8 @@ mapfile -t services < <(
   find "$repo_root" -maxdepth 1 -mindepth 1 -type d -name 'huaweicloud-sdk-*' \
     -printf '%f\n' \
   | sed 's/^huaweicloud-sdk-//' \
-  | sort
+  | sort \
+  | grep -vE '^(all|codecheck|core)$'
 )
 
 if [ "${#services[@]}" -eq 0 ]; then
