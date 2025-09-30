From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] WIP: add cygwin workflow
Date: Tue, 30 Sep 2025 16:25:11 +0000
Message-ID: <447520.patch.34a0e5add37b@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/34a0e5add37be556be3e350d51e89f1d32079929
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/cygwin.yml | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 .github/workflows/cygwin.yml

diff --git a/.github/workflows/cygwin.yml b/.github/workflows/cygwin.yml
new file mode 100644
index 000000000000..869045b4e0b8
--- /dev/null
+++ b/.github/workflows/cygwin.yml
@@ -0,0 +1,28 @@
+name: cygwin
+on:
+  push:
+jobs:
+  build:
+    runs-on: ubuntu-latest
+    steps:
+      - uses: actions/checkout@v5
+      - uses: DeterminateSystems/nix-installer-action@main
+      - uses: DeterminateSystems/magic-nix-cache-action@main
+      - run: nix build .#cygwinSystem.config.system.build.tarball
+      - uses: actions/upload-artifact@v4
+        with:
+          name: tarball
+          path: result
+  test:
+    runs-on: windows-latest
+    needs: build
+    steps:
+      - uses: actions/download-artifact@v4
+        with:
+          name: tarball
+      - run: tarball/install.ps1 cygwin
+      - run: cygwin/cygwin.ps1 -c 'nix build --no-sandbox nixpkgs#cygwinSystem.config.system.build.tarball'
+      - uses: actions/upload-artifact@v4
+        with:
+          name: tarball
+          path: result
