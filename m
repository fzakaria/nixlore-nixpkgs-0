From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cider-2: fix updateScript
Date: Tue, 02 Sep 2025 17:40:21 +0000
Message-ID: <439656.patch.6af268dc22db@nixpkgs.nixlore.dev>
In-Reply-To: <439656@nixpkgs.nixlore.dev>
References: <439656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439656/commits/6af268dc22dbed710d954773d040127d6492e593
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cider-2/updater.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ci/cider-2/updater.sh b/pkgs/by-name/ci/cider-2/updater.sh
index 20ab34f37465..6c0166806e4c 100755
--- a/pkgs/by-name/ci/cider-2/updater.sh
+++ b/pkgs/by-name/ci/cider-2/updater.sh
@@ -29,7 +29,7 @@ fi
 cd ../../../..
 
 if [[ "${1-default}" != "--deps-only" ]]; then
-    SHA="$(nix-prefetch-url --quiet --unpack --type sha256 $DEB_URL)"
+    SHA="$(nix-prefetch-url --quiet --type sha256 $DEB_URL)"
     SRI=$(nix --experimental-features nix-command hash to-sri "sha256:$SHA")
     update-source-version cider-2 "$NEW_VERSION" "$SRI"
 fi
