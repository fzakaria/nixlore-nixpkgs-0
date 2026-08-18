From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prs: add macos patch
Date: Tue, 18 Aug 2026 23:39:33 +0000
Message-ID: <554112.patch.7b0f8395f6d1@nixpkgs.nixlore.dev>
In-Reply-To: <554112@nixpkgs.nixlore.dev>
References: <554112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554112/commits/7b0f8395f6d12d58d57a84ac95dd28f6a7169a9a
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-fix-macos-compilation-error.patch    | 23 +++++++++++++++++++
 pkgs/by-name/pr/prs/package.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/pr/prs/0001-fix-macos-compilation-error.patch

diff --git a/pkgs/by-name/pr/prs/0001-fix-macos-compilation-error.patch b/pkgs/by-name/pr/prs/0001-fix-macos-compilation-error.patch
new file mode 100644
index 000000000000..27fc0514d9bb
--- /dev/null
+++ b/pkgs/by-name/pr/prs/0001-fix-macos-compilation-error.patch
@@ -0,0 +1,23 @@
+From dd29c60992714a160e88c32f6ec8848e7ccbee12 Mon Sep 17 00:00:00 2001
+From: Daeho Ro <40587651+daeho-ro@users.noreply.github.com>
+Date: Thu, 22 Jan 2026 21:10:43 +0900
+Subject: [PATCH] Fix macos compilation error
+
+---
+ cli/src/util/clipboard.rs | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/cli/src/util/clipboard.rs b/cli/src/util/clipboard.rs
+index e3669c1..9b38359 100644
+--- a/cli/src/util/clipboard.rs
++++ b/cli/src/util/clipboard.rs
+@@ -662,7 +662,7 @@ pub(crate) struct NotifyHandle(
+ impl NotifyHandle {
+     /// Explicitly close the notification
+     fn close(self) {
+-        #[cfg(all(feature = "notify", not(target_env = "musl")))]
++        #[cfg(all(feature = "notify", not(target_env = "musl"), not(target_os = "macos")))]
+         self.0.close();
+     }
+ }
+
diff --git a/pkgs/by-name/pr/prs/package.nix b/pkgs/by-name/pr/prs/package.nix
index 81f815f02791..582c3244bfed 100644
--- a/pkgs/by-name/pr/prs/package.nix
+++ b/pkgs/by-name/pr/prs/package.nix
@@ -25,6 +25,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-U0qaFrRp2KTKejPivd62tWM7qsGiBmGsWrEpTnCroyY=";
   };
 
+  patches = [ ./0001-fix-macos-compilation-error.patch ];
+
   cargoHash = "sha256-xPF3HeDU6AXQ0M4utko3SCuLVBjj/qMjTCeSUT6kGmo=";
 
   nativeBuildInputs = [
