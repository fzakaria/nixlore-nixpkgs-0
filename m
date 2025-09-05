From: "Shelvacu" <git@shelvacu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sm64coopdx: patch out update check
Date: Fri, 05 Sep 2025 03:01:52 +0000
Message-ID: <440307.patch.3d7bf59c6744@nixpkgs.nixlore.dev>
In-Reply-To: <440307@nixpkgs.nixlore.dev>
References: <440307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440307/commits/3d7bf59c6744448787248d03705b758e4e691025
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/sm64coopdx/no-update-check.patch | 12 ++++++++++++
 pkgs/by-name/sm/sm64coopdx/package.nix           |  2 ++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/by-name/sm/sm64coopdx/no-update-check.patch

diff --git a/pkgs/by-name/sm/sm64coopdx/no-update-check.patch b/pkgs/by-name/sm/sm64coopdx/no-update-check.patch
new file mode 100644
index 000000000000..524efe06cefe
--- /dev/null
+++ b/pkgs/by-name/sm/sm64coopdx/no-update-check.patch
@@ -0,0 +1,12 @@
+diff --git i/src/pc/update_checker.c w/src/pc/update_checker.c
+index e83414106..53909c075 100644
+--- i/src/pc/update_checker.c
++++ w/src/pc/update_checker.c
+@@ -127,6 +127,7 @@ void get_version_remote(void) {
+ }
+ 
+ void check_for_updates(void) {
++    return;
+     LOADING_SCREEN_MUTEX(loading_screen_set_segment_text("Checking For Updates"));
+ 
+     get_version_remote();
diff --git a/pkgs/by-name/sm/sm64coopdx/package.nix b/pkgs/by-name/sm/sm64coopdx/package.nix
index 5b90f2890b97..542048170496 100644
--- a/pkgs/by-name/sm/sm64coopdx/package.nix
+++ b/pkgs/by-name/sm/sm64coopdx/package.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-FHH3+pGowkT8asDmU9qxPNDKy4VPKlkA0X7e4gnX9KY=";
   };
 
+  patches = [ ./no-update-check.patch ];
+
   nativeBuildInputs = [ makeWrapper ];
 
   buildInputs = [
