From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/26] fixup! funkwhale: 2.0.17 -> 2.0.18
Date: Tue, 21 Apr 2026 10:18:21 +0000
Message-ID: <512046.patch.3cddaea4a68e@nixpkgs.nixlore.dev>
In-Reply-To: <512046@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046/commits/3cddaea4a68e323deca1499bd444f16e0a1b6faa
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../funkwhale/fix-sidebar-search-scroll.patch | 37 ++++++++-----------
 1 file changed, 16 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/fu/funkwhale/fix-sidebar-search-scroll.patch b/pkgs/by-name/fu/funkwhale/fix-sidebar-search-scroll.patch
index d235156d40ff..9cf52861042c 100644
--- a/pkgs/by-name/fu/funkwhale/fix-sidebar-search-scroll.patch
+++ b/pkgs/by-name/fu/funkwhale/fix-sidebar-search-scroll.patch
@@ -1,5 +1,5 @@
---- a/src/shell/Search.vue	2026-11-26 17:51:42.907681974 +0530
-+++ b/src/shell/Search.vue	2026-11-26 17:51:32.475077724 +0530
+--- a/src/shell/Search.vue	2026-11-26 18:38:05.235415998 +0530
++++ b/src/shell/Search.vue	2026-11-26 18:39:19.050089290 +0530
 @@ -1,8 +1,8 @@
  <script setup lang="ts">
 -import { refDebounced, watchDebounced, useElementBounding } from '@vueuse/core'
@@ -77,7 +77,7 @@
  // RSS and Federation (remote object) search
  
  type Category = 'rss' | 'federation'
-@@ -286,9 +266,28 @@
+@@ -286,9 +266,26 @@
  
  <template>
    <div
@@ -107,7 +107,7 @@
    <Modal
      v-model="isOpen"
      autofocus="off"
-@@ -297,12 +296,23 @@
+@@ -297,12 +294,23 @@
      :priority="12"
    >
      <template #topleft>
@@ -137,11 +137,10 @@
      </template>
  
      <!-- Federation (Fetch) -->
-@@ -856,54 +866,34 @@
-       />
+@@ -857,53 +865,33 @@
      </template>
    </Modal>
--
+ 
 -  <!-- Global search input (either in sidebar or on modal - follows the placeholder) -->
 -
 -  <Teleport to="body">
@@ -177,13 +176,20 @@
 -    flex-grow: 1;
 -    border: none;
 -    border-radius: 8px;
--    height: 48px;
--    flex-shrink: 0;
++  .sidebarSearch {
++    width: 100%;
+     height: 48px;
+     flex-shrink: 0;
 -    opacity: .2;
 -    transition: all .2s;
 -}
 -.input.input.input {
--    height: 48px;
++    cursor: pointer;
++  }
++
++  .modalSearch {
++    flex-grow: 1;
+     height: 48px;
 -    z-index: v-bind("isOpen ? 99999 : 0");
 -    position: fixed;
 -    &> * {
@@ -191,17 +197,6 @@
 -    }
 -    transition: width .2s, top .3s, left .4s;
 -}
-+
-+  .sidebarSearch {
-+    width: 100%;
-+    height: 48px;
-+    flex-shrink: 0;
-+    cursor: pointer;
-+  }
-+
-+  .modalSearch {
-+    flex-grow: 1;
-+    height: 48px;
 +    display: flex;
 +  }
 +
