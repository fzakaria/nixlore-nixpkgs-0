From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] fixup! karrot: init at 17.4.2
Date: Fri, 06 Nov 2026 12:36:11 +0000
Message-ID: <583995.patch.f6945a1a6a9c@nixpkgs.nixlore.dev>
In-Reply-To: <583995@nixpkgs.nixlore.dev>
References: <583995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583995/commits/f6945a1a6a9c82307b726266238d24e4d2221de0
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../karrot/fix-empty-groups-create-link.patch | 23 +++++++++++++++++++
 pkgs/by-name/ka/karrot/frontend.nix           |  5 ++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ka/karrot/fix-empty-groups-create-link.patch

diff --git a/pkgs/by-name/ka/karrot/fix-empty-groups-create-link.patch b/pkgs/by-name/ka/karrot/fix-empty-groups-create-link.patch
new file mode 100644
index 000000000000..5ba9b2c65e16
--- /dev/null
+++ b/pkgs/by-name/ka/karrot/fix-empty-groups-create-link.patch
@@ -0,0 +1,23 @@
+diff --git a/src/groupInfo/components/GroupGalleryUI.vue b/src/groupInfo/components/GroupGalleryUI.vue
+index 84e7216..8f9fe29 100644
+--- a/src/groupInfo/components/GroupGalleryUI.vue
++++ b/src/groupInfo/components/GroupGalleryUI.vue
+@@ -122,6 +122,18 @@
+           </template>
+         </i18n-t>
+       </p>
++      <p
++        v-else-if="expanded"
++        class="header"
++        :class="{'has-joined-groups': hasJoinedGroups}"
++      >
++        <router-link
++          :to="{ name: 'groupCreate' }"
++          class="underline"
++        >
++          {{ t('GROUP.CREATE_TITLE') }}
++        </router-link>
++      </p>
+       <div v-if="hasOtherGroupsToShow">
+         <GroupGalleryCards :groups="filteredOtherGroups" />
+       </div>
diff --git a/pkgs/by-name/ka/karrot/frontend.nix b/pkgs/by-name/ka/karrot/frontend.nix
index e5f4ddbcc7a6..97823f64efe2 100644
--- a/pkgs/by-name/ka/karrot/frontend.nix
+++ b/pkgs/by-name/ka/karrot/frontend.nix
@@ -26,6 +26,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-aQAeHK8vw2wJr1+qUzv1cWdm0ghzf0hHURVYepF2kpo=";
   };
 
+  patches = [
+    # TODO: upstream this fix and fetchpatch
+    ./fix-empty-groups-create-link.patch
+  ];
+
   nativeBuildInputs = [
     yarnConfigHook
     yarnBuildHook
