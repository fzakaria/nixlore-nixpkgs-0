From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] HACK: wip
Date: Tue, 30 Sep 2025 16:25:12 +0000
Message-ID: <447520.patch.c6ce3fdfd95c@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/c6ce3fdfd95c74e20f7e851c44ee6dc107f4e94b
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/cygwin.yml | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/.github/workflows/cygwin.yml b/.github/workflows/cygwin.yml
index 869045b4e0b8..96ecdc1f4f40 100644
--- a/.github/workflows/cygwin.yml
+++ b/.github/workflows/cygwin.yml
@@ -8,7 +8,8 @@ jobs:
       - uses: actions/checkout@v5
       - uses: DeterminateSystems/nix-installer-action@main
       - uses: DeterminateSystems/magic-nix-cache-action@main
-      - run: nix build .#cygwinSystem.config.system.build.tarball
+      - name: build
+        run: nix build .#cygwinSystem.config.system.build.tarball
       - uses: actions/upload-artifact@v4
         with:
           name: tarball
@@ -20,9 +21,12 @@ jobs:
       - uses: actions/download-artifact@v4
         with:
           name: tarball
-      - run: tarball/install.ps1 cygwin
-      - run: cygwin/cygwin.ps1 -c 'nix build --no-sandbox nixpkgs#cygwinSystem.config.system.build.tarball'
-      - uses: actions/upload-artifact@v4
-        with:
-          name: tarball
-          path: result
+      - name: install
+        run: tarball/install.ps1 cygwin
+      - name: build
+        shell: cygwin/cygwin.ps1 {0}
+        run: nix build --no-sandbox nixpkgs#hello
+      # - uses: actions/upload-artifact@v4
+      #   with:
+      #     name: tarball
+      #     path: result
