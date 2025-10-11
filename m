From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] copyPkgconfigItems: Fix structured attrs support
Date: Sat, 11 Oct 2025 21:28:36 +0000
Message-ID: <451140.patch.6665e8f4b4d7@nixpkgs.nixlore.dev>
In-Reply-To: <451140@nixpkgs.nixlore.dev>
References: <451140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451140/commits/6665e8f4b4d7ce1adee4d4af40ec81d25ddbe839
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/copy-pkgconfig-items.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/copy-pkgconfig-items.sh b/pkgs/build-support/setup-hooks/copy-pkgconfig-items.sh
index 8c04ec9b5f0e..5985cc7457dd 100644
--- a/pkgs/build-support/setup-hooks/copy-pkgconfig-items.sh
+++ b/pkgs/build-support/setup-hooks/copy-pkgconfig-items.sh
@@ -28,8 +28,10 @@ copyPkgconfigItems() {
         return
     fi
 
+    concatTo pkgConfigArray pkgconfigItems
+
     pkgconfigdir="${!outputDev}/lib/pkgconfig"
-    for pkgconfigItem in $pkgconfigItems; do
+    for pkgconfigItem in ${pkgConfigArray[@]}; do
         if [[ -f "$pkgconfigItem" ]]; then
             substituteAllInPlace "$pkgconfigItem"
             echo "Copying '$pkgconfigItem' into '${pkgconfigdir}'"
