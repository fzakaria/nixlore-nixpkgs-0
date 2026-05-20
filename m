From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] casacpp: fix build with clang
Date: Wed, 20 May 2026 01:01:49 +0000
Message-ID: <522111.patch.6621c6e9e066@nixpkgs.nixlore.dev>
In-Reply-To: <522111@nixpkgs.nixlore.dev>
References: <522111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522111/commits/6621c6e9e066f6bd7b45ab8cb443552321d5e730
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../Fix-Vi2DataProvider-move-semantics.patch  | 58 +++++++++++++++++++
 pkgs/by-name/ca/casacpp/package.nix           |  5 ++
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ca/casacpp/Fix-Vi2DataProvider-move-semantics.patch

diff --git a/pkgs/by-name/ca/casacpp/Fix-Vi2DataProvider-move-semantics.patch b/pkgs/by-name/ca/casacpp/Fix-Vi2DataProvider-move-semantics.patch
new file mode 100644
index 000000000000..e291e966987f
--- /dev/null
+++ b/pkgs/by-name/ca/casacpp/Fix-Vi2DataProvider-move-semantics.patch
@@ -0,0 +1,58 @@
+From 7d946685a48be3a0c854793950b7d0dd95125041 Mon Sep 17 00:00:00 2001
+From: Kiran Shila <me@kiranshila.com>
+Date: Wed, 20 May 2026 15:11:25 +0800
+Subject: Fix Vi2DataProvider move semantics
+
+---
+ msvis/MSVis/statistics/Vi2DataProvider.h | 18 ++++++++----------
+ 1 file changed, 8 insertions(+), 10 deletions(-)
+
+diff --git a/msvis/MSVis/statistics/Vi2DataProvider.h b/msvis/MSVis/statistics/Vi2DataProvider.h
+index 4570d13..cb76a2e 100644
+--- a/msvis/MSVis/statistics/Vi2DataProvider.h
++++ b/msvis/MSVis/statistics/Vi2DataProvider.h
+@@ -121,7 +121,7 @@ public:
+ 	}
+ 
+ 	Vi2DataProvider(Vi2DataProvider&& other)
+-		: vi2(other.vi2)
++		: vi2(std::move(other.vi2))
+ 		, mergedColumns(other.mergedColumns)
+ 		, datasetIndex(other.datasetIndex)
+ 		, datasetChunkOrigin(other.datasetChunkOrigin)
+@@ -130,14 +130,13 @@ public:
+ 		, component(other.component)
+ 		, use_data_weights(other.use_data_weights)
+ 		, omit_flagged_data(other.omit_flagged_data)
+-		, data_iterator(other.data_iterator)
+-		, weights_iterator(other.weights_iterator)
+-		, mask_iterator(other.mask_iterator) {
+-		other.vi2 = nullptr;
++		, data_iterator(std::move(other.data_iterator))
++		, weights_iterator(std::move(other.weights_iterator))
++		, mask_iterator(std::move(other.mask_iterator)) {
+ 	}
+ 
+ 	Vi2DataProvider& operator=(Vi2DataProvider&& other) {
+-		vi2 = other.vi2;
++		vi2 = std::move(other.vi2);
+ 		mergedColumns = other.mergedColumns;
+ 		datasetIndex = other.datasetIndex;
+ 		datasetChunkOrigin = other.datasetChunkOrigin;
+@@ -146,10 +145,9 @@ public:
+ 		component = other.component;
+ 		const_cast<casacore::Bool&> (use_data_weights) = other.use_data_weights;
+ 		const_cast<casacore::Bool&> (omit_flagged_data) = other.omit_flagged_data;
+-		data_iterator = other.data_iterator;
+-		weights_iterator = other.weights_iterator;
+-		mask_iterator = other.mask_iterator;
+-		other.vi2 = nullptr;
++		data_iterator = std::move(other.data_iterator);
++		weights_iterator = std::move(other.weights_iterator);
++		mask_iterator = std::move(other.mask_iterator);
+ 		return *this;
+ 	}
+ 
+-- 
+2.53.0
+
diff --git a/pkgs/by-name/ca/casacpp/package.nix b/pkgs/by-name/ca/casacpp/package.nix
index f495ec40a467..6a701b79e35b 100644
--- a/pkgs/by-name/ca/casacpp/package.nix
+++ b/pkgs/by-name/ca/casacpp/package.nix
@@ -58,6 +58,11 @@ stdenv.mkDerivation (finalAttrs: {
     # leaving it empty, and remove hardcoded absolute cmake build paths from
     # Cflags (which would embed /nix/store paths from the build environment).
     ./casacpp-pkgconfig.patch
+
+    # TODO: remove this once the upstream resolves this issue
+    #   error: call to implicitly-deleted copy constructor of 'std::unique_ptr<vi::VisibilityIterator2>'
+    #   error: object of type 'std::unique_ptr<vi::VisibilityIterator2>' cannot be assigned because its copy assignment operator is implicitly deleted
+    ./Fix-Vi2DataProvider-move-semantics.patch
   ];
 
   postPatch = ''
