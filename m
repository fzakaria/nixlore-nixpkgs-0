From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] librewolf-unwrapped: 149.0-1 -> 149.0.2-2
Date: Wed, 27 Aug 2025 08:50:29 +0000
Message-ID: <437452.patch.b853bf5ee858@nixpkgs.nixlore.dev>
In-Reply-To: <437452@nixpkgs.nixlore.dev>
References: <437452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437452/commits/b853bf5ee8583b4e1e9281347cc517614246be4a
X-GitHub-Login: darkprof83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://codeberg.org/librewolf/source/compare/149.0-1...149.0.2-2
(cherry picked from commit c74b019541c0a1baf40fc8efe867d9b4208e0675)
---
 pkgs/by-name/li/librewolf-unwrapped/librewolf.nix |  2 ++
 pkgs/by-name/li/librewolf-unwrapped/package.nix   |  6 +++++-
 pkgs/by-name/li/librewolf-unwrapped/src.json      | 10 +++++-----
 3 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
index 451272246c32..a1cd00a257d5 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
@@ -30,6 +30,8 @@ rec {
     cp ${source}/assets/search-config.json services/settings/dumps/main/search-config.json
     sed -i '/MOZ_SERVICES_HEALTHREPORT/ s/True/False/' browser/moz.configure
 
+    sed -i '/# This must remain last./i gkrust_features += ["glean_disable_upload"]\'$'\n' toolkit/library/rust/gkrust-features.mozbuild
+
     cp ${source}/patches/pref-pane/category-librewolf.svg browser/themes/shared/preferences
     cp ${source}/patches/pref-pane/librewolf.css browser/themes/shared/preferences
     cp ${source}/patches/pref-pane/librewolf.inc.xhtml browser/components/preferences
diff --git a/pkgs/by-name/li/librewolf-unwrapped/package.nix b/pkgs/by-name/li/librewolf-unwrapped/package.nix
index a3826334a130..d279ee6ccf2c 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/package.nix
@@ -48,5 +48,9 @@ in
 }).override
   {
     crashreporterSupport = false;
-    enableOfficialBranding = false;
+    # This will set `MOZILLA_OFFICIAL=1`, which is set by the mozconfig upstream, but has to
+    # be set manually in our case.
+    # This will not override the branding as `branding` is already set to the official
+    # Librewolf branding.
+    enableOfficialBranding = true;
   }
diff --git a/pkgs/by-name/li/librewolf-unwrapped/src.json b/pkgs/by-name/li/librewolf-unwrapped/src.json
index 12adef839149..ce93d8944f06 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/src.json
+++ b/pkgs/by-name/li/librewolf-unwrapped/src.json
@@ -1,11 +1,11 @@
 {
-  "packageVersion": "149.0-1",
+  "packageVersion": "149.0.2-2",
   "source": {
-    "rev": "149.0-1",
-    "hash": "sha256-lf9psaFT9PMk8CozjvUqBb6hxHct2kdzcVbQDbID+0U="
+    "rev": "149.0.2-2",
+    "hash": "sha256-rnDL98f3vwpcRmWfNuTcp2SDk6CKiOPEZFYnNsVDUa0="
   },
   "firefox": {
-    "version": "149.0",
-    "hash": "sha512-zdhxp3OPtw2FpwPonEh00b9EGEtMmyiQGQKty/olwZlnXnRjBrtZ1mgh5uzRfgfJm2akjYJ/OazKbDsBK5U3Gg=="
+    "version": "149.0.2",
+    "hash": "sha512-hEpG7gaOzcZrcifQiaBXrT9JRRFP6iyygNXio4PQoCL8ZiitV8Bo6jTPFZRy9jxQ6n7RKLwRoLJ/Frt7Z9fzzw=="
   }
 }
