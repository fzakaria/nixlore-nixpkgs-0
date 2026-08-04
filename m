From: "Euclid Projects" <e.hasanov.250194@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] Add GitHub Actions workflow for ISO build
Date: Tue, 04 Aug 2026 03:14:38 +0000
Message-ID: <549013.patch.0c29f6bb5ad2@nixpkgs.nixlore.dev>
In-Reply-To: <549013@nixpkgs.nixlore.dev>
References: <549013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549013/commits/0c29f6bb5ad26a242b7f43f1542fb2a8a0e04d10
X-GitHub-Login: euclidprojects
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/iso.yml | 63 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 .github/workflows/iso.yml

diff --git a/.github/workflows/iso.yml b/.github/workflows/iso.yml
new file mode 100644
index 000000000000..017779d95afc
--- /dev/null
+++ b/.github/workflows/iso.yml
@@ -0,0 +1,63 @@
+name: ISO Build
+
+on:
+  push:
+    branches:
+      - master
+  workflow_dispatch:
+
+permissions:
+  contents: read
+
+jobs:
+  iso:
+    name: Build Euclid Linux 3D ISO
+    runs-on: ubuntu-latest
+    timeout-minutes: 360
+
+    defaults:
+      run:
+        working-directory: euclid-linux-3d
+
+    steps:
+      - name: Checkout repository
+        uses: actions/checkout@v4
+
+      - name: Install Nix
+        uses: cachix/install-nix-action@v31
+
+      - name: Show flake outputs
+        run: |
+          nix flake show \
+            --extra-experimental-features "nix-command flakes"
+
+      - name: Build ISO
+        run: |
+          nix build .#iso.euclid-linux-3d-iso \
+            --extra-experimental-features "nix-command flakes" \
+            --print-build-logs
+
+      - name: Verify ISO
+        run: |
+          find result/iso -maxdepth 1 -type f -print
+
+          if ! find result/iso -maxdepth 1 -type f -name "*.iso" | grep -q .; then
+            echo "ERROR: No ISO file was generated."
+            exit 1
+          fi
+
+      - name: Calculate checksum
+        run: |
+          cd result/iso
+          sha256sum *.iso > SHA256SUMS
+          cat SHA256SUMS
+
+      - name: Upload ISO
+        uses: actions/upload-artifact@v4
+        with:
+          name: euclid-linux-3d-iso
+          path: |
+            euclid-linux-3d/result/iso/*.iso
+            euclid-linux-3d/result/iso/SHA256SUMS
+          if-no-files-found: error
+          retention-days: 30
