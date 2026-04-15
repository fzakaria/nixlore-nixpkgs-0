From: "Michael Schneider" <michael@m1-s.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CI: add new workflow for nixos-test-driver tests
Date: Wed, 15 Apr 2026 17:34:21 +0000
Message-ID: <510368.patch.6ce9710a0767@nixpkgs.nixlore.dev>
In-Reply-To: <510368@nixpkgs.nixlore.dev>
References: <510368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510368/commits/6ce9710a0767fc75c35202e63d1eeafaadc9be16
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/nixos-test-driver.yml | 39 +++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 .github/workflows/nixos-test-driver.yml

diff --git a/.github/workflows/nixos-test-driver.yml b/.github/workflows/nixos-test-driver.yml
new file mode 100644
index 000000000000..f0f0fdeb60e1
--- /dev/null
+++ b/.github/workflows/nixos-test-driver.yml
@@ -0,0 +1,39 @@
+name: NixOS test driver
+
+on:
+  pull_request:
+    paths:
+      - 'nixos/lib/test-driver/**'
+
+permissions: {}
+
+defaults:
+  run:
+    shell: bash
+
+jobs:
+  tests:
+    runs-on: ubuntu-24.04
+    timeout-minutes: 60
+    steps:
+      - uses: actions/checkout@de0fac2e4500dabe0009e67214ff5f5447ce83dd # v6.0.2
+        with:
+          persist-credentials: false
+
+      - uses: cachix/install-nix-action@616559265b40713947b9c190a8ff4b507b5df49b # v31.10.4
+        with:
+          extra_nix_config: |
+            sandbox = true
+            auto-allocate-uids = true
+            extra-system-features = uid-range
+            experimental-features = nix-command auto-allocate-uids cgroups
+            extra-sandbox-paths = /dev/net
+
+      - uses: cachix/cachix-action@1eb2ef646ac0255473d23a5907ad7b04ce94065c # v17
+        continue-on-error: true
+        with:
+          name: ${{ vars.CACHIX_NAME || 'nixpkgs-gha' }}
+          extraPullNames: nixpkgs-gha
+
+      - name: Run nixos-test-driver tests
+        run: nix-build -A nixosTests.nixos-test-driver
