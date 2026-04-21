From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] fixup! funkwhale: 2.0.17 -> 2.0.18
Date: Tue, 21 Apr 2026 10:18:23 +0000
Message-ID: <512046.patch.7f04f4e45626@nixpkgs.nixlore.dev>
In-Reply-To: <512046@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046/commits/7f04f4e45626e48a39598ca82c5c1a9b5e64d70d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../funkwhale/fix-sidebar-search-scroll.patch | 58 +++++++------------
 1 file changed, 20 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/fu/funkwhale/fix-sidebar-search-scroll.patch b/pkgs/by-name/fu/funkwhale/fix-sidebar-search-scroll.patch
index 33775feec0f3..3743b9f30d3c 100644
--- a/pkgs/by-name/fu/funkwhale/fix-sidebar-search-scroll.patch
+++ b/pkgs/by-name/fu/funkwhale/fix-sidebar-search-scroll.patch
@@ -1,20 +1,30 @@
 diff -u -r a/src/App.vue b/src/App.vue
---- a/src/App.vue	2026-11-26 19:29:22.912193949 +0530
-+++ b/src/App.vue	2026-11-26 19:29:22.912681146 +0530
-@@ -147,7 +147,7 @@
+--- a/src/App.vue	2026-11-26 20:56:40.920184623 +0530
++++ b/src/App.vue	2026-11-26 20:56:40.923184655 +0530
+@@ -146,21 +146,18 @@
+ <style scoped>
  .responsive {
    display: grid !important;
-   grid-template-columns: 300px minmax(0, 1fr);
+-  grid-template-columns: 300px minmax(0, 1fr);
 -  grid-template-rows: min-content auto 4rem;
-+  grid-template-rows: min-content auto min-content;
++  grid-template-columns: minmax(0, 1fr);
  
    min-height: 100vh;
  
-@@ -161,6 +161,7 @@
-       "sidebar main"
-       "sidebar main"
-       "player player";
-+    grid-template-rows: 1fr 1fr min-content;
+   grid-template-areas:
+-    "sidebar sidebar"
+-    "main main"
+-    "player player";
++    "sidebar"
++    "main";
+ 
+   @media screen and (min-width: 1024px) {
++    grid-template-columns: 300px minmax(0, 1fr);
+     grid-template-areas:
+-      "sidebar main"
+-      "sidebar main"
+-      "player player";
++      "sidebar main";
    }
  }
  </style>
@@ -232,31 +242,3 @@ diff -u -r a/src/shell/Search.vue b/src/shell/Search.vue
 +    height: 48px;
 +  }
  </style>
-diff -u -r a/src/shell/Sidebar.vue b/src/shell/Sidebar.vue
---- a/src/shell/Sidebar.vue	2026-11-26 19:29:22.912502249 +0530
-+++ b/src/shell/Sidebar.vue	2026-11-26 19:29:22.944634631 +0530
-@@ -402,7 +402,6 @@
- 
- .sidebar {
-   &.sticky-content {
--    overflow: auto;
-     top: 0;
- 
-     .upload-progress {
-@@ -473,6 +472,8 @@
-     .menu-links {
-       padding: 0 16px 72px;
-       flex-grow: 1;
-+      overflow-y: auto;
-+      overscroll-behavior: contain;
-     }
-   }
- 
-@@ -484,7 +485,6 @@
-   }
- 
-   @media screen and (min-width: 1024px) {
--    height: 100%;
- 
-     :global(.hide-on-desktop) {
-       display: none !important;
