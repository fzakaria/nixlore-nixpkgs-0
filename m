From: "Cameron Brown" <me@cbrxyz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caffeine-ng: 4.2.0 -> 4.3.2
Date: Sat, 23 May 2026 18:49:40 +0000
Message-ID: <523441.patch.9a03e4931fda@nixpkgs.nixlore.dev>
In-Reply-To: <523441@nixpkgs.nixlore.dev>
References: <523441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523441/commits/9a03e4931fda89c2daa00b2846a7d88387966841
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caffeine-ng/fix-build.patch | 9 ---------
 pkgs/by-name/ca/caffeine-ng/package.nix     | 4 ++--
 2 files changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ca/caffeine-ng/fix-build.patch b/pkgs/by-name/ca/caffeine-ng/fix-build.patch
index cf075451138f..5600731771d7 100644
--- a/pkgs/by-name/ca/caffeine-ng/fix-build.patch
+++ b/pkgs/by-name/ca/caffeine-ng/fix-build.patch
@@ -13,12 +13,3 @@ index 3e4f9ea..5b82861 100644
  )
  
  dependency('pygobject-3.0')
-@@ -82,7 +78,7 @@ configure_file(
- 
- install_data(
-   'share/applications/caffeine.desktop',
--  install_dir: '/etc/xdg/autostart',
-+  install_dir: join_paths(get_option('sysconfdir'), 'xdg/autostart'),
- )
- 
- install_data(
diff --git a/pkgs/by-name/ca/caffeine-ng/package.nix b/pkgs/by-name/ca/caffeine-ng/package.nix
index 25db55074f19..481aa8870161 100644
--- a/pkgs/by-name/ca/caffeine-ng/package.nix
+++ b/pkgs/by-name/ca/caffeine-ng/package.nix
@@ -19,14 +19,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "caffeine-ng";
-  version = "4.2.0";
+  version = "4.3.2";
   pyproject = false;
 
   src = fetchFromCodeberg {
     owner = "WhyNotHugo";
     repo = "caffeine-ng";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-uYzLRZ+6ZgIwhSuJWRBpLYHgonX7sFXgUZid0V26V0Q=";
+    hash = "sha256-eJ/0lzE5X1WFhgTAgI/SOmtxPbK7ppTk90RWobPZk2o=";
   };
 
   nativeBuildInputs = [
