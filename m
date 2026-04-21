From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/26] fixup! funkwhale: 2.0.17 -> 2.0.18
Date: Tue, 21 Apr 2026 10:18:19 +0000
Message-ID: <512046.patch.a9029e9ba5fc@nixpkgs.nixlore.dev>
In-Reply-To: <512046@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046/commits/a9029e9ba5fc258e7c9d36b56bc4ffd7dcccd771
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../funkwhale/fix-sidebar-search-scroll.patch | 192 ++++++++++++++++++
 pkgs/by-name/fu/funkwhale/frontend.nix        |   6 +-
 2 files changed, 197 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/fu/funkwhale/fix-sidebar-search-scroll.patch

diff --git a/pkgs/by-name/fu/funkwhale/fix-sidebar-search-scroll.patch b/pkgs/by-name/fu/funkwhale/fix-sidebar-search-scroll.patch
new file mode 100644
index 000000000000..d818aaf282f7
--- /dev/null
+++ b/pkgs/by-name/fu/funkwhale/fix-sidebar-search-scroll.patch
@@ -0,0 +1,192 @@
+--- a/src/shell/Search.vue	2026-11-26 17:51:42.907681974 +0530
++++ b/src/shell/Search.vue	2026-11-26 17:51:32.475077724 +0530
+@@ -1,8 +1,8 @@
+ <script setup lang="ts">
+-import { refDebounced, watchDebounced, useElementBounding } from '@vueuse/core'
++import { refDebounced, watchDebounced } from '@vueuse/core'
+ import axios from 'axios'
+ import { trim } from 'lodash-es'
+-import { computed, ref, useTemplateRef, watch } from 'vue'
++import { computed, nextTick, ref, useTemplateRef, watch } from 'vue'
+ import { useI18n } from 'vue-i18n'
+ 
+ import onKeyboardShortcut from '~/composables/onKeyboardShortcut'
+@@ -38,10 +38,23 @@
+ 
+ const { t } = useI18n()
+ 
+-const globalSearchInput = useTemplateRef('globalSearchInput')
++const sidebarSearchInput = useTemplateRef('sidebarSearchInput')
++const modalSearchInput = useTemplateRef('modalSearchInput')
++
++const openSearch = () => {
++  isOpen.value = true
++  nextTick(() => {
++    modalSearchInput.value?.focus()
++  })
++}
++
++const onSidebarKeydown = (e: KeyboardEvent) => {
++  if (e.key === 'Tab' || e.key === 'Escape') return
++  openSearch()
++}
+ 
+ const focusSearch = () => {
+-  globalSearchInput.value?.focus();
++  openSearch()
+ }
+ 
+ onKeyboardShortcut(['shift', 'f'], focusSearch, true)
+@@ -64,39 +77,6 @@
+ 
+ const isLoading = ref(false)
+ 
+-// Search input sizing
+-const outerRef = useTemplateRef('outer')
+-const innerRef = useTemplateRef('inner')
+-
+-const outerBounds = useElementBounding(outerRef)
+-const innerBounds = useElementBounding(innerRef)
+-
+-const searchStyle = computed(() => {
+-  const b = isOpen.value ? innerBounds : outerBounds
+-
+-  // Guard against the split-second where the element might be unmounted (0 width)
+-  if (b.width.value === 0) return ''
+-
+-  return `left: ${b.left.value}px; top: ${b.top.value}px; width: ${b.width.value}px;`
+-})
+-
+-watch(isOpen, (newVal) => {
+-  setTimeout(() => {
+-    if (newVal) innerBounds.update()
+-    else outerBounds.update()
+-  }, 300)
+-
+-  setTimeout(() => {
+-    if (newVal) innerBounds.update()
+-    else outerBounds.update()
+-  }, 50)
+-
+-  setTimeout(() => {
+-    if (newVal) innerBounds.update()
+-    else outerBounds.update()
+-  }, 100)
+-})
+-
+ // RSS and Federation (remote object) search
+ 
+ type Category = 'rss' | 'federation'
+@@ -286,9 +266,26 @@
+ 
+ <template>
+   <div
+-    ref="outer"
+-    class="secondary raised interactive solid" :class="[$style.placeholder]"
+-  />
++    class="shape-field-full"
++    @click="openSearch"
++  >
++    <Input
++      ref="sidebarSearchInput"
++      v-model="query"
++      class="shape-field-full"
++      ui-sunken
++      autocomplete="search"
++      type="search"
++      icon="bi:search"
++      :placeholder="t('components.audio.SearchBar.placeholder.search')"
++      @click="openSearch"
++      @keydown="onSidebarKeydown"
++    >
++      <template #start>
++        <Icon icon="bi:search" />
++      </template>
++    </Input>
++  </div>
+   <Modal
+     v-model="isOpen"
+     autofocus="off"
+@@ -297,12 +294,21 @@
+     :priority="12"
+   >
+     <template #topleft>
+-      <!-- The following is a placeholder for the original input element and contributes only its position and dimensions -->
+-      <div
+-        ref="inner"
+-        ui-raised
+-        class="color-default-solid" :class="[$style.placeholder]"
+-      />
++      <Input
++        ref="modalSearchInput"
++        v-model="query"
++        class="shape-field-full"
++        ui-sunken
++        autocomplete="search"
++        type="search"
++        icon="bi:search"
++        :placeholder="t('components.audio.SearchBar.placeholder.search')"
++        autofocus
++      >
++        <template #start>
++          <Icon icon="bi:search" />
++        </template>
++      </Input>
+     </template>
+ 
+     <!-- Federation (Fetch) -->
+@@ -856,54 +862,10 @@
+       />
+     </template>
+   </Modal>
+-
+-  <!-- Global search input (either in sidebar or on modal - follows the placeholder) -->
+-
+-  <Teleport to="body">
+-    <div
+-      :style="searchStyle"
+-      :class="$style.input"
+-    >
+-      <Input
+-        ref="globalSearchInput"
+-        v-model="query"
+-        class="shape-field-full"
+-        ui-sunken
+-        autocomplete="search"
+-        type="search"
+-        icon="bi:search"
+-        :placeholder="t('components.audio.SearchBar.placeholder.search')"
+-        :autofocus="isOpen || undefined"
+-      >
+-        <template #start>
+-          <Icon icon="bi:search" />
+-        </template>
+-      </Input>
+-    </div>
+-  </Teleport>
+ </template>
+ 
+ <style module>
+   :global(.search-section)~.hideIfAfterSection {
+     display: none;
+   }
+-.placeholder {
+-    position: relative;
+-    flex-grow: 1;
+-    border: none;
+-    border-radius: 8px;
+-    height: 48px;
+-    flex-shrink: 0;
+-    opacity: .2;
+-    transition: all .2s;
+-}
+-.input.input.input {
+-    height: 48px;
+-    z-index: v-bind("isOpen ? 99999 : 0");
+-    position: fixed;
+-    &> * {
+-        z-index: 99999;
+-    }
+-    transition: width .2s, top .3s, left .4s;
+-}
+ </style>
diff --git a/pkgs/by-name/fu/funkwhale/frontend.nix b/pkgs/by-name/fu/funkwhale/frontend.nix
index f15733a27da5..bfdab566919b 100644
--- a/pkgs/by-name/fu/funkwhale/frontend.nix
+++ b/pkgs/by-name/fu/funkwhale/frontend.nix
@@ -23,11 +23,15 @@ stdenv.mkDerivation (finalAttrs: {
 
     # when signing up the ui errors with a length not found in the console
     ./signup-bug.patch
+
+    # Prevent sidebar search input from scrolling independently from sidebar
+    ./fix-sidebar-search-scroll.patch
   ];
 
   missingHashes = ./missing-hashes.json;
   offlineCache = yarn-berry_4.fetchYarnBerryDeps {
-    inherit (finalAttrs) src patches sourceRoot;
+    inherit (finalAttrs) src sourceRoot;
+    patches = [ ./yarn-4.14-support.patch ];
     missingHashes = ./missing-hashes.json;
     hash = "sha256-N6hgAw1mi+vazXJGO+t5kqoGrmz8AmosLObcZMVhQBg=";
   };
