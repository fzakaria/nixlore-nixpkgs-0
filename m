From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdbook-rss-feed: refactor: move from `all-packages` to `pkgs/by-name`
Date: Sun, 16 Aug 2026 17:06:43 +0000
Message-ID: <553380.patch.36a95019eda5@nixpkgs.nixlore.dev>
In-Reply-To: <553380@nixpkgs.nixlore.dev>
References: <553380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553380/commits/36a95019eda51d4a9951673d2de621b9e9b2916f
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

inspired by the curl package
---
 pkgs/by-name/md/mdbook-rss-feed-full/package.nix | 12 ++++++++++++
 pkgs/top-level/all-packages.nix                  |  5 -----
 2 files changed, 12 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/md/mdbook-rss-feed-full/package.nix

diff --git a/pkgs/by-name/md/mdbook-rss-feed-full/package.nix b/pkgs/by-name/md/mdbook-rss-feed-full/package.nix
new file mode 100644
index 000000000000..e6ac78ecd07e
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-rss-feed-full/package.nix
@@ -0,0 +1,12 @@
+{
+  mdbook-rss-feed,
+  ...
+}@args:
+
+mdbook-rss-feed.override (
+  {
+    withAtom = true;
+    withJsonFeed = true;
+  }
+  // removeAttrs args [ "mdbook-rss-feed" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d619cc5bc579..0d9dfb171ffc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7331,11 +7331,6 @@ with pkgs;
   inherit (mailmanPackages) mailman mailman-hyperkitty;
   mailman-web = mailmanPackages.web;
 
-  mdbook-rss-feed-full = mdbook-rss-feed.override {
-    withAtom = true;
-    withJsonFeed = true;
-  };
-
   micro-full = micro.wrapper.override {
     extraPackages = [
       wl-clipboard
