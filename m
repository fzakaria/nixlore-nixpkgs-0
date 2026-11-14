From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unsure: Support updating package hash from default branch
Date: Sat, 14 Nov 2026 10:27:07 +0000
Message-ID: <588059.patch.14f052445e77@nixpkgs.nixlore.dev>
In-Reply-To: <588059@nixpkgs.nixlore.dev>
References: <588059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588059/commits/14f052445e77f49a0075d3cd9c7595ea4ddcf068
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unsure/update.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unsure/update.sh b/pkgs/by-name/un/unsure/update.sh
index e0620d22e354..bab31e068adf 100755
--- a/pkgs/by-name/un/unsure/update.sh
+++ b/pkgs/by-name/un/unsure/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p yq jq common-updater-scripts dart
+#!nix-shell -i bash -p common-updater-scripts dart jq nix-update yq
 
 set -o errexit -o nounset -o pipefail
 
@@ -22,3 +22,5 @@ if ! [[ -f pubspec.lock ]]; then
 fi
 
 yq . "${tmpdir}/pubspec.lock" >"${package_dir}/pubspec.lock.json"
+
+nix-update --version=branch unsure
