From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] linphonePackages.linphone-desktop: don't create a `.desktop` file under `~/.local/share/applications`
Date: Thu, 27 Aug 2026 14:04:17 +0000
Message-ID: <557062.patch.11b3459d58d2@nixpkgs.nixlore.dev>
In-Reply-To: <557062@nixpkgs.nixlore.dev>
References: <557062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557062/commits/11b3459d58d2f3029e572be125ce9eba7d37da52
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e0eae1eb29b12f71bf9a00bbe70f06f28fbc7a0d)
---
 .../linphone/linphone-desktop/default.nix     |  3 +++
 .../no-user-desktop-file.patch                | 19 +++++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/no-user-desktop-file.patch

diff --git a/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix
index 6637736c3441..3099c238c81c 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix
@@ -57,6 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
     ./do-not-manually-compute-sdk-version.patch
     ./always-install-desktop-files.patch
     ./use-absolute-resource-paths.patch
+    # Linphone creates a broken desktop file.
+    # See: https://github.com/NixOS/nixpkgs/issues/551204
+    ./no-user-desktop-file.patch
 
     # .mkv recordings are broken in NixOS and other distros (see
     # https://github.com/NixOS/nixpkgs/issues/219551), and simply changing the
diff --git a/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/no-user-desktop-file.patch b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/no-user-desktop-file.patch
new file mode 100644
index 000000000000..5971a5e306c9
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/no-user-desktop-file.patch
@@ -0,0 +1,19 @@
+diff --git a/Linphone/core/App.cpp b/Linphone/core/App.cpp
+index 315632d..78eba8b 100644
+--- a/Linphone/core/App.cpp
++++ b/Linphone/core/App.cpp
+@@ -1567,14 +1567,7 @@ QString App::getApplicationPath() const {
+ }
+ 
+ void App::exportDesktopFile() {
+-	QDir dir(ApplicationsDirectory);
+-	if (!dir.exists() && !dir.mkpath(ApplicationsDirectory)) {
+-		qWarning() << QStringLiteral("Unable to build applications dir path: `%1`.").arg(ApplicationsDirectory);
+-		return;
+-	}
+-
+ 	const QString confPath(ApplicationsDirectory + EXECUTABLE_NAME ".desktop");
+-	if (generateDesktopFile(confPath, true, false)) generateDesktopFile(confPath, false, false);
+ }
+ 
+ bool App::generateDesktopFile(const QString &confPath, bool remove, bool openInBackground) {
