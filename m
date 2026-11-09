From: "snapetech" <keith@snape.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pleazyng-bin: update to 3.0.45
Date: Mon, 09 Nov 2026 22:56:06 +0000
Message-ID: <585758.patch.0361c557c342@nixpkgs.nixlore.dev>
In-Reply-To: <585758@nixpkgs.nixlore.dev>
References: <585758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585758/commits/0361c557c342657de2d604a1cd00708eefa46648
X-GitHub-Login: snapetech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/pleazyng-bin/package.nix         | 14 +++++++-------
 pkgs/by-name/pl/pleazyng-bin/webkit-runtime.json | 16 ++++++++--------
 2 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/pl/pleazyng-bin/package.nix b/pkgs/by-name/pl/pleazyng-bin/package.nix
index 708b8f65bb06..8c03d48e760f 100644
--- a/pkgs/by-name/pl/pleazyng-bin/package.nix
+++ b/pkgs/by-name/pl/pleazyng-bin/package.nix
@@ -15,30 +15,30 @@
   zstd,
 }:
 let
-  version = "3.0.7";
+  version = "3.0.45";
   # Fetch GPL packaging helpers with their original license rather than vendoring
   # them as Nixpkgs contributions under COPYING.
   relocateCaches = fetchurl {
-    url = "https://raw.githubusercontent.com/snapetech-org/pleazyng/a8b0105b74659166ad85605cf754851c09fbfb9f/linux/packaging/flatpak/relocate-caches.py";
+    url = "https://raw.githubusercontent.com/snapetech-org/pleazyng/3f135d18dc5ef1bb7984ca1959900d86c6e898de/linux/packaging/flatpak/relocate-caches.py";
     sha256 = "39afab559ba590a1eea0ad59a687234483d3377fd77ecda9f007da9823179921";
   };
   rebuildPixbuf = fetchurl {
-    url = "https://raw.githubusercontent.com/snapetech-org/pleazyng/a8b0105b74659166ad85605cf754851c09fbfb9f/linux/packaging/rebuild-pixbuf-cache.py";
+    url = "https://raw.githubusercontent.com/snapetech-org/pleazyng/3f135d18dc5ef1bb7984ca1959900d86c6e898de/linux/packaging/rebuild-pixbuf-cache.py";
     sha256 = "ab9ae42d2061af4f6b1dfd9aab2abd88416cefd0082a31217d0ea7e9b3251325";
   };
   webkitInstaller = fetchurl {
-    url = "https://raw.githubusercontent.com/snapetech-org/pleazyng/a8b0105b74659166ad85605cf754851c09fbfb9f/linux/packaging/install-webkit-helpers.py";
+    url = "https://raw.githubusercontent.com/snapetech-org/pleazyng/3f135d18dc5ef1bb7984ca1959900d86c6e898de/linux/packaging/install-webkit-helpers.py";
     sha256 = "fc28ccb4ff06df8fd5ff4212f84d221143560b9309ad497cf47b72c366ed71ba";
   };
 
   sources = {
     x86_64-linux = {
       arch = "x64";
-      sha256 = "fbe98082916f0131981d71e4fee4dba900a2da1b62d9f82b9a3555e1da09fde9";
+      sha256 = "9f0f1d2eb30d0363ea9116ea079524fcba10c6ead766da0b209cdc46b02330ec";
     };
     aarch64-linux = {
       arch = "arm64";
-      sha256 = "6d02b9fc2d7fb142093e9b5b34846674339ae068c722e51db80f65413a31643d";
+      sha256 = "63a6fb788d5041127228c571ae044aa2edf6bb8a21319a90ccaaaabbd2a5d94c";
     };
   };
   source =
@@ -48,7 +48,7 @@ let
     pname = "pleazyng-bundle";
     inherit version;
     src = fetchurl {
-      url = "https://github.com/snapetech-org/pleazyng/releases/download/v3.0.7/pleazyng-linux-${source.arch}.tar.gz";
+      url = "https://github.com/snapetech-org/pleazyng/releases/download/v3.0.45/pleazyng-linux-${source.arch}.tar.gz";
       inherit (source) sha256;
     };
     # Preserve native engines, models and providers exactly as released.
diff --git a/pkgs/by-name/pl/pleazyng-bin/webkit-runtime.json b/pkgs/by-name/pl/pleazyng-bin/webkit-runtime.json
index e93f36a7e0d4..27ca944721d4 100644
--- a/pkgs/by-name/pl/pleazyng-bin/webkit-runtime.json
+++ b/pkgs/by-name/pl/pleazyng-bin/webkit-runtime.json
@@ -1,16 +1,16 @@
 {
   "arm64": {
-    "version": "2.52.6-0ubuntu0.24.04.1",
-    "url": "https://ports.ubuntu.com/ubuntu-ports/pool/main/w/webkit2gtk/libwebkit2gtk-4.1-0_2.52.6-0ubuntu0.24.04.1_arm64.deb",
-    "sha256": "508f97ca47c45464c0e43480ebe983a0b4b484dd1a76031272f762662943b7c9",
+    "version": "2.52.6-0ubuntu0.24.04.2",
+    "url": "https://ports.ubuntu.com/ubuntu-ports/pool/main/w/webkit2gtk/libwebkit2gtk-4.1-0_2.52.6-0ubuntu0.24.04.2_arm64.deb",
+    "sha256": "85629246d18ac069b80f05854007931356357d9108627ce5ace6bb90ae320b1b",
     "triplet": "aarch64-linux-gnu",
-    "library_sha256": "86165e97505a6c75d53a571bb595f5890d919c7a34cb9f2e0f27a5281f86e526"
+    "library_sha256": "9f314284dd700d61c3b48029f7d98fb66cdeb0644e2a08670325e19e63b040d7"
   },
   "x64": {
-    "version": "2.52.6-0ubuntu0.24.04.1",
-    "url": "https://security.ubuntu.com/ubuntu/pool/main/w/webkit2gtk/libwebkit2gtk-4.1-0_2.52.6-0ubuntu0.24.04.1_amd64.deb",
-    "sha256": "3b3f7e2c36c679fd60392f6526b8c5659d6c5db324ebe792003831dc8108ac03",
+    "version": "2.52.6-0ubuntu0.24.04.2",
+    "url": "https://security.ubuntu.com/ubuntu/pool/main/w/webkit2gtk/libwebkit2gtk-4.1-0_2.52.6-0ubuntu0.24.04.2_amd64.deb",
+    "sha256": "0f0278776be4250283a2120e849f9d0d856d5f3e45e886e2ced92fa93f58a969",
     "triplet": "x86_64-linux-gnu",
-    "library_sha256": "7ef3b4c0ed13fc66ed405e322af087d91401d2a96aca8f2f4cd34876abdb285d"
+    "library_sha256": "2983a129e5b223e44ce9bdf18565d51e020cafeb5f159f36fb635a43c9924618"
   }
 }
