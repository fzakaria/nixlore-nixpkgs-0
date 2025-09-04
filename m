From: "Ofir" <admin@hostme.co.il>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Create warp-terminal-update.yaml
Date: Thu, 04 Sep 2025 12:13:21 +0000
Message-ID: <440135.patch.50ee001a0aed@nixpkgs.nixlore.dev>
In-Reply-To: <440135@nixpkgs.nixlore.dev>
References: <440135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440135/commits/50ee001a0aed1818a5de9ed117c8aba142083294
X-GitHub-Login: InSelfControll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Auto update for warp-terminal package versions.json
---
 .github/workflows/warp-terminal-update.yaml | 60 +++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 .github/workflows/warp-terminal-update.yaml

diff --git a/.github/workflows/warp-terminal-update.yaml b/.github/workflows/warp-terminal-update.yaml
new file mode 100644
index 000000000000..d4249c4b02a1
--- /dev/null
+++ b/.github/workflows/warp-terminal-update.yaml
@@ -0,0 +1,60 @@
+name: Update & Rebuild Warp Terminal Package
+
+on:
+  schedule:
+    # Run every two weeks on Monday at 9:00 AM UTC
+    - cron: '0 9 */14 * 1'
+  workflow_dispatch:
+
+permissions:
+  contents: write   # allow pushing directly to main
+
+jobs:
+  rebuild-and-update:
+    if: ${{ github.event_name == 'schedule' || (github.event_name == 'workflow_dispatch' && github.actor == github.repository_owner) }}
+    runs-on: ubuntu-latest
+    env:
+      NIXPKGS_ALLOW_UNFREE: "1"
+
+    steps:
+    - name: Checkout repository
+      uses: actions/checkout@v4
+      with:
+        token: ${{ secrets.GITHUB_TOKEN }}
+
+    - name: Install Nix (>=2.22.1)
+      uses: cachix/install-nix-action@v22
+      with:
+        nix_path: nixpkgs=channel:nixos-unstable
+        install_url: https://releases.nixos.org/nix/nix-2.22.1/install
+        extra_nix_config: |
+          experimental-features = nix-command flakes
+
+    - name: Run update.sh
+      run: |
+        cd pkgs/by-name/wa/warp-terminal
+        chmod +x update.sh
+        ./update.sh
+
+    - name: Check for changes in versions.json
+      id: git_changes
+      run: |
+        if git diff --quiet pkgs/by-name/wa/warp-terminal/versions.json; then
+          echo "update_needed=false" >> $GITHUB_OUTPUT
+        else
+          echo "update_needed=true" >> $GITHUB_OUTPUT
+        fi
+
+    - name: Test build Warp Terminal
+      if: steps.git_changes.outputs.update_needed == 'true'
+      run: |
+        NIXPKGS_ALLOW_UNFREE=1 nix-build -E "with import <nixpkgs> {}; callPackage ./pkgs/by-name/wa/warp-terminal/package.nix {}"
+
+    - name: Commit & Push changes to main
+      if: steps.git_changes.outputs.update_needed == 'true'
+      run: |
+        git config user.name "github-actions[bot]"
+        git config user.email "github-actions[bot]@users.noreply.github.com"
+        git add pkgs/by-name/wa/warp-terminal/versions.json
+        git commit -m "warp-terminal: automatic update"
+        git push origin HEAD:main
