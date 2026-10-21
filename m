From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozc: fix Qt6.12 compatibility
Date: Wed, 21 Oct 2026 11:12:51 +0000
Message-ID: <576793.patch.caa35c536e7f@nixpkgs.nixlore.dev>
In-Reply-To: <576793@nixpkgs.nixlore.dev>
References: <576793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576793/commits/caa35c536e7fe080acb5e6054e0f60a2959371b1
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozc/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
index a5d6cb619bc9..58454e8cfeb1 100644
--- a/pkgs/by-name/mo/mozc/package.nix
+++ b/pkgs/by-name/mo/mozc/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildBazelPackage,
   fetchFromGitHub,
+  fetchpatch,
   qt6,
   pkg-config,
   protobuf_27,
@@ -79,6 +80,15 @@ buildBazelPackage rec {
     "unix/ibus:ibus_mozc"
   ];
 
+  patches = [
+    # https://github.com/google/mozc/issues/1594
+    (fetchpatch {
+      name = "mozc-qt6-12-compat.patch";
+      url = "https://github.com/google/mozc/commit/29c082a64b577b661694148760a2ae19817beb57.patch";
+      hash = "sha256-Gft1mnLPSMexDMg/PVhwjUVl9D9g1cVGvVNgFmpK168=";
+    })
+  ];
+
   postPatch = ''
     # replace protobuf with our own
     rm -r src/third_party/protobuf
