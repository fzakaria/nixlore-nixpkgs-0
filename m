From: "Euclid Projects" <e.hasanov.250194@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] Fix ISO checksum and artifact upload
Date: Tue, 04 Aug 2026 03:14:40 +0000
Message-ID: <549013.patch.e5026f4c6ea7@nixpkgs.nixlore.dev>
In-Reply-To: <549013@nixpkgs.nixlore.dev>
References: <549013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549013/commits/e5026f4c6ea7b323e79b98533c2cbba9e0516278
X-GitHub-Login: euclidprojects
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/iso.yml | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/.github/workflows/iso.yml b/.github/workflows/iso.yml
index 017779d95afc..ddd065717bb3 100644
--- a/.github/workflows/iso.yml
+++ b/.github/workflows/iso.yml
@@ -46,9 +46,23 @@ jobs:
             exit 1
           fi
 
-      - name: Calculate checksum
+            - name: Prepare ISO artifact
         run: |
-          cd result/iso
+          rm -rf artifact
+          mkdir -p artifact
+
+          iso_file="$(find -L result/iso -type f -name '*.iso' -print -quit)"
+
+          if [ -z "$iso_file" ]; then
+            echo "ERROR: No ISO file was found."
+            exit 1
+          fi
+
+          echo "Found ISO: $iso_file"
+
+          cp -L "$iso_file" artifact/
+
+          cd artifact
           sha256sum *.iso > SHA256SUMS
           cat SHA256SUMS
 
@@ -56,8 +70,6 @@ jobs:
         uses: actions/upload-artifact@v4
         with:
           name: euclid-linux-3d-iso
-          path: |
-            euclid-linux-3d/result/iso/*.iso
-            euclid-linux-3d/result/iso/SHA256SUMS
+          path: euclid-linux-3d/artifact/
           if-no-files-found: error
           retention-days: 30
