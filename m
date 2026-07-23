From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qt: remove gtk2 from qt.platformTheme
Date: Thu, 23 Jul 2026 23:44:56 +0000
Message-ID: <545071.patch.c336ec894e6c@nixpkgs.nixlore.dev>
In-Reply-To: <545071@nixpkgs.nixlore.dev>
References: <545071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545071/commits/c336ec894e6c1e562093ea90a01530a6c371e288
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 nixos/modules/config/qt.nix                   | 19 +------------------
 2 files changed, 3 insertions(+), 18 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 2bfdc1e6b150..592d87bee2e0 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -138,6 +138,8 @@
   Deployments running the server and worker in the same network namespace must also set at least the worker
   `AUTHENTIK_LISTEN__HTTP` address so that the server and worker do not bind to the same address.
 
+- `qt.platformTheme` no longer supports the `gtk2` option as GTK 2 had reached end-of-life and will be removed in Nixpkgs.
+
 - `services.paperless` has been updated to paperless-ngx 3.0, a major release; review the [upstream v3 migration guide](https://docs.paperless-ngx.com/migration-v3/) before upgrading.
   - paperless-ngx 3 requires a non-default `PAPERLESS_SECRET_KEY`. The module now generates one automatically, reusing the key from earlier NixOS releases so existing sessions keep working; a key set via `environmentFile` still takes precedence.
   - The full-text search backend changed from Whoosh to Tantivy. The search index is rebuilt automatically on the first start after upgrading, which can take a while for large document sets.
diff --git a/nixos/modules/config/qt.nix b/nixos/modules/config/qt.nix
index 7b2f0f8332f5..04aec113e2bb 100644
--- a/nixos/modules/config/qt.nix
+++ b/nixos/modules/config/qt.nix
@@ -12,10 +12,6 @@ let
       qgnomeplatform
       qgnomeplatform-qt6
     ];
-    gtk2 = [
-      libsForQt5.qtstyleplugins
-      qt6Packages.qt6gtk2
-    ];
     kde = [
       kdePackages.kio
       kdePackages.plasma-integration
@@ -36,10 +32,6 @@ let
     bb10dark = [ libsForQt5.qtstyleplugins ];
     cde = [ libsForQt5.qtstyleplugins ];
     cleanlooks = [ libsForQt5.qtstyleplugins ];
-    gtk2 = [
-      libsForQt5.qtstyleplugins
-      qt6Packages.qt6gtk2
-    ];
     motif = [ libsForQt5.qtstyleplugins ];
     plastique = [ libsForQt5.qtstyleplugins ];
 
@@ -128,17 +120,12 @@ in
             "qt6Packages"
             "qt6ct"
           ]
-          [
-            "qt6Packages"
-            "qt6gtk2"
-          ]
         ];
         description = ''
           Selects the platform theme to use for Qt applications.
 
           The options are
           - `gnome`: Use GNOME theme with [qgnomeplatform](https://github.com/FedoraQt/QGnomePlatform)
-          - `gtk2`: Use GTK theme with [qtstyleplugins](https://github.com/qt/qtstyleplugins)
           - `kde`: Use Qt settings from Plasma.
           - `lxqt`: Use LXQt style set using the [lxqt-config-appearance](https://github.com/lxqt/lxqt-config)
              application.
@@ -162,10 +149,6 @@ in
             "libsForQt5"
             "qtstyleplugins"
           ]
-          [
-            "qt6Packages"
-            "qt6gtk2"
-          ]
           [
             "qt6Packages"
             "qtstyleplugin-kvantum"
@@ -180,7 +163,7 @@ in
             [adwaita](https://github.com/FedoraQt/adwaita-qt)
           - `breeze`: Use the Breeze style from
             [breeze](https://github.com/KDE/breeze)
-          - `bb10bright`, `bb10dark`, `cleanlooks`, `gtk2`, `motif`, `plastique`:
+          - `bb10bright`, `bb10dark`, `cleanlooks`, `motif`, `plastique`:
             Use styles from
             [qtstyleplugins](https://github.com/qt/qtstyleplugins)
           - `kvantum`: Use styles from
