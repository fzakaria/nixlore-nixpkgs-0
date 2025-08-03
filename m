From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] CI: Use new versioning support from CMakeLists.txt
Date: Sun, 03 Aug 2025 13:22:40 +0000
Message-ID: <430636.patch.cc703df3448e@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/cc703df3448eec913a5003408d6b525a39e98431
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calamares-nixos-extensions/src/ci/RELEASE.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/ci/RELEASE.sh b/pkgs/by-name/ca/calamares-nixos-extensions/src/ci/RELEASE.sh
index b648f9f50519..37e0e53b410c 100755
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/ci/RELEASE.sh
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/ci/RELEASE.sh
@@ -140,7 +140,7 @@ fi
 ### Get version number for this release
 #
 #
-V=$( cd "$BUILDDIR" && make show-version | grep ^CALAMARES_VERSION | sed s/^[A-Z_]*=// )
+V=$( cmake -DVERSION_STYLE=short -P CMakeLists.txt )
 test -n "$V" || { echo "Could not obtain version in $BUILDDIR ." ; exit 1 ; }
 
 ### Create signed tag
