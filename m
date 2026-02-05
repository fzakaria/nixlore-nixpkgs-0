From: "zowie" <git@zowie.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [backport 25.11] dolphin: fix crash when connecting to samba
Date: Thu, 05 Feb 2026 22:22:48 +0000
Message-ID: <487446.patch.b9f627477a79@nixpkgs.nixlore.dev>
In-Reply-To: <487446@nixpkgs.nixlore.dev>
References: <487446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487446/commits/b9f627477a79ced3b28d0834483aed9b49f7486f
X-GitHub-Login: z0w13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a bug in KDE Dolphin before v25.11.80 that causes it to crash when
connecting to samba shares (and potentially in other circumstances,
see [bug 451050](https://bugs.kde.org/show_bug.cgi?id=451050).

As mentioned in the bug report commit [d0f8985b4](https://invent.kde.org/system/dolphin/-/commit/d0f8985b4c5c790781be6fcd06d299f087e78756) fixes it.
---
 pkgs/kde/gear/dolphin/default.nix             |  5 +-
 .../dolphin/dolphin-samba-crash-fix.patch     | 81 +++++++++++++++++++
 2 files changed, 85 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/kde/gear/dolphin/dolphin-samba-crash-fix.patch

diff --git a/pkgs/kde/gear/dolphin/default.nix b/pkgs/kde/gear/dolphin/default.nix
index 1ed6a97e44b3..aed6e4a7bbe1 100644
--- a/pkgs/kde/gear/dolphin/default.nix
+++ b/pkgs/kde/gear/dolphin/default.nix
@@ -4,6 +4,9 @@
 }:
 mkKdeDerivation {
   pname = "dolphin";
-
+  patches = [
+    # backported fix for https://bugs.kde.org/show_bug.cgi?id=451050
+    ./dolphin-samba-crash-fix.patch
+  ];
   extraBuildInputs = [ qtmultimedia ];
 }
diff --git a/pkgs/kde/gear/dolphin/dolphin-samba-crash-fix.patch b/pkgs/kde/gear/dolphin/dolphin-samba-crash-fix.patch
new file mode 100644
index 000000000000..98fe0da2e031
--- /dev/null
+++ b/pkgs/kde/gear/dolphin/dolphin-samba-crash-fix.patch
@@ -0,0 +1,81 @@
+From d0f8985b4c5c790781be6fcd06d299f087e78756 Mon Sep 17 00:00:00 2001
+From: Wendi Gan <gwdx@mail.ustc.edu.cn>
+Date: Tue, 2 Sep 2025 10:38:32 +0800
+Subject: [PATCH] DolphinTabPage, DolphinView: Fix duplicate folder for MTP
+ device
+
+Issue:
+When opening an MTP device via the sidebar, Dolphin shows one "Internal shared storage" folder. However, clicking the entry again results in a duplicate folder being displayed.
+This regression was introduced by !865 (commit 6c7c047).
+
+Reason:
+The URL of an MTP device in the sidebar is `mtp:udi=/org/kde/solid/udev/sys/devices/...`. When clicking to open the MTP device, it is redirected to `mtp:/...`.
+- On the first click (no cache), `KCoreDirListerCache::slotUpdateResult()` calls `KCoreDirListerPrivate::emitItems()`.
+- On the second click (with cache), `KCoreDirListerCache::slotRedirection()` first calls `KCoreDirListerPrivate::emitItems()`. Besides, `DolphinTabPage::slotViewUrlRedirection()` calls `KCoreDirLister::openUrl()`, which triggers `CachedItemsJob::start()`, and eventually calls `KCoreDirListerPrivate::emitItems()` again. As a result, two `KCoreDirLister::itemsAdded` signals are emitted, causing `m_pendingItemsToInsert` to be appended twice.
+
+---
+
+BUG 496414:
+Need to rename folder twice to make it reflect in the tab title.
+
+Reason:
+`m_url` is updated after emitting the `DolphinView::redirection` signal. It triggers `DolphinTabWidget::tabUrlChanged()`, which still uses the old URL and thus resets the tab title incorrectly.
+
+---
+
+Change:
+- Revert the change in `DolphinTabPage::slotViewUrlRedirection()`.
+- Update `m_url` before `DolphinView::redirection` to fix BUG 496414.
+- Emit `DolphinView::urlChanged` signal to refresh the navigator of the inactive view.
+
+BUG: 506634
+CCBUG: 497313
+CCBUG: 496414
+---
+ src/dolphintabpage.cpp    | 12 +-----------
+ src/views/dolphinview.cpp |  5 ++++-
+ 2 files changed, 5 insertions(+), 12 deletions(-)
+
+diff --git a/src/dolphintabpage.cpp b/src/dolphintabpage.cpp
+index 8e06bbb694..35c244c9ef 100644
+--- a/src/dolphintabpage.cpp
++++ b/src/dolphintabpage.cpp
+@@ -470,17 +470,7 @@ void DolphinTabPage::slotViewActivated()
+ 
+ void DolphinTabPage::slotViewUrlRedirection(const QUrl &oldUrl, const QUrl &newUrl)
+ {
+-    // Make sure the url of the view is updated. BUG:496414
+-    if (splitViewEnabled()) {
+-        if (primaryViewContainer()->view()->url() == oldUrl) {
+-            primaryViewContainer()->view()->setUrl(newUrl);
+-        }
+-        if (secondaryViewContainer()->view()->url() == oldUrl) {
+-            secondaryViewContainer()->view()->setUrl(newUrl);
+-        }
+-    } else {
+-        activeViewContainer()->view()->setUrl(newUrl);
+-    }
++    Q_UNUSED(oldUrl)
+     Q_EMIT activeViewUrlChanged(newUrl);
+ }
+ 
+diff --git a/src/views/dolphinview.cpp b/src/views/dolphinview.cpp
+index f48767e11d..e8772fdad8 100644
+--- a/src/views/dolphinview.cpp
++++ b/src/views/dolphinview.cpp
+@@ -1786,8 +1786,11 @@ void DolphinView::observeCreatedItem(const QUrl &url)
+ void DolphinView::slotDirectoryRedirection(const QUrl &oldUrl, const QUrl &newUrl)
+ {
+     if (oldUrl.matches(url(), QUrl::StripTrailingSlash)) {
+-        Q_EMIT redirection(oldUrl, newUrl);
++        // Update the view's URL before emitting signals.
+         m_url = newUrl; // #186947
++        Q_EMIT urlChanged(m_url);
++
++        Q_EMIT redirection(oldUrl, newUrl);
+     }
+ }
+ 
+-- 
+GitLab
+
