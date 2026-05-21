From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: document desktopToDarwinBundle hook
Date: Thu, 21 May 2026 17:11:59 +0000
Message-ID: <522725.patch.15c6532ad43e@nixpkgs.nixlore.dev>
In-Reply-To: <522725@nixpkgs.nixlore.dev>
References: <522725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522725/commits/15c6532ad43e7507764485bb1894038e94067013
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/desktop-to-darwin-bundle.md | 60 +++++++++++++++++++++++++++
 doc/nav.json                          |  4 ++
 doc/redirects.json                    |  9 ++++
 3 files changed, 73 insertions(+)
 create mode 100644 doc/hooks/desktop-to-darwin-bundle.md

diff --git a/doc/hooks/desktop-to-darwin-bundle.md b/doc/hooks/desktop-to-darwin-bundle.md
new file mode 100644
index 000000000000..559c032d3e7f
--- /dev/null
+++ b/doc/hooks/desktop-to-darwin-bundle.md
@@ -0,0 +1,60 @@
+# desktoToDarwinBundle {#desktop-to-darwin-bundle}
+
+This hook takes freedesktop {file}`*.desktop` files, and converts them to equivalent Darwin {file}`*.app` bundles.
+
+This hook runs in the {command}`fixup` phase of the stdenv build process.
+
+
+There are no variables to control or disable this hook.
+
+## Examples {#desktop-to-darwin-bundle-examples}
+
+:::{.example #ex-desktop-to-darwin-bundle}
+
+### Using `desktopToDarwinBundle`
+
+```nix
+{
+  stdenv,
+  emptyDirectory,
+  copyDesktopItems,
+  desktopToDarwinBundle,
+  sqlite,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "some-cross-platform-project";
+  version = "1.0";
+
+  src = emptyDirectory;
+
+  nativeBuildInputs = [
+    # Registers hook for copying freedesktop icons
+    copyDesktopItems
+    # Register this hook converting freedesktop files to Darwin bundles
+    desktopToDarwinBundle
+  ];
+
+  buildInputs = [
+    sqlite
+  ];
+
+  buildFlags = [
+    "production"
+  ];
+
+  desktopItems = [
+    # Copy the included desktop file from the source
+    "assets/crossPlat.desktop"
+  ];
+
+  postInstall = ''
+    install -Dm444 assets/crossPlat.svg "$out/share/icons/hicolor/scalable/apps/crossPlat.svg"
+  '';
+
+  meta = {
+    mainProgram = "crossPlat";
+    description = "runs on Darwin and Linux";
+  };
+})
+```
+:::
diff --git a/doc/nav.json b/doc/nav.json
index 92b3e8629753..8b4a8df0b909 100644
--- a/doc/nav.json
+++ b/doc/nav.json
@@ -457,6 +457,10 @@
                   "id": "desktop-file-utils",
                   "file": "hooks/desktop-file-utils.section.md"
                 },
+                {
+                  "id": "desktop-to-darwin-bundle",
+                  "file": "hooks/desktop-to-darwin-bundle.md"
+                },
                 {
                   "id": "gdk-pixbuf",
                   "file": "hooks/gdk-pixbuf.section.md"
diff --git a/doc/redirects.json b/doc/redirects.json
index 67a01bbf7073..6b595ba8beb0 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -2564,6 +2564,9 @@
   "ssec-pkgs-dockerTools-buildImage-examples": [
     "index.html#ssec-pkgs-dockerTools-buildImage-examples"
   ],
+  "ex-desktop-to-darwin-bundle": [
+    "index.html#ex-desktop-to-darwin-bundle"
+  ],
   "ex-dockerTools-buildImage": [
     "index.html#ex-dockerTools-buildImage"
   ],
@@ -2852,6 +2855,12 @@
   "desktop-file-utils": [
     "index.html#desktop-file-utils"
   ],
+  "desktop-to-darwin-bundle": [
+    "index.html#desktop-to-darwin-bundle"
+  ],
+  "desktop-to-darwin-bundle-examples": [
+    "index.html#desktop-to-darwin-bundle-examples"
+  ],
   "setup-hook-gdk-pixbuf": [
     "index.html#setup-hook-gdk-pixbuf"
   ],
