From: "Luna Simons" <luna@bddvlpr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recon: disable update checker
Date: Sun, 29 Nov 2026 10:12:46 +0000
Message-ID: <594970.patch.27e6f887488b@nixpkgs.nixlore.dev>
In-Reply-To: <594970@nixpkgs.nixlore.dev>
References: <594970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594970/commits/27e6f887488bfeac046a04e71eb37d8e41b4947d
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recon/disable-updates.patch | 13 +++++++++++++
 pkgs/by-name/re/recon/package.nix           |  2 ++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/by-name/re/recon/disable-updates.patch

diff --git a/pkgs/by-name/re/recon/disable-updates.patch b/pkgs/by-name/re/recon/disable-updates.patch
new file mode 100644
index 000000000000..a8b10c936a4e
--- /dev/null
+++ b/pkgs/by-name/re/recon/disable-updates.patch
@@ -0,0 +1,13 @@
+diff --git a/lib/main.dart b/lib/main.dart
+index aa1f122..55862a4 100644
+--- a/lib/main.dart
++++ b/lib/main.dart
+@@ -101,7 +101,7 @@ class _ReConState extends State<ReCon> {
+   late AuthenticationData _authData = widget.cachedAuthentication;
+   ApiClient? _apiClient;
+   late NotificationClient _notificationClient;
+-  bool _checkedForUpdate = false;
++  bool _checkedForUpdate = true;
+
+   void showUpdateDialogOnFirstBuild(BuildContext context) {
+     final navigator = Navigator.of(context);
diff --git a/pkgs/by-name/re/recon/package.nix b/pkgs/by-name/re/recon/package.nix
index 3b75c1eb958b..c8699cd30414 100644
--- a/pkgs/by-name/re/recon/package.nix
+++ b/pkgs/by-name/re/recon/package.nix
@@ -22,6 +22,8 @@ flutter347.buildFlutterApplication (finalAttrs: {
 
   nativeBuildInputs = [ copyDesktopItems ];
 
+  patches = [ ./disable-updates.patch ];
+
   passthru.updateScript = nix-update-script { };
 
   postInstall = ''
