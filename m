From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.audiotube: add patch for pybind11
Date: Sat, 16 May 2026 02:58:21 +0000
Message-ID: <520708.patch.b605ef3ac171@nixpkgs.nixlore.dev>
In-Reply-To: <520708@nixpkgs.nixlore.dev>
References: <520708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520708/commits/b605ef3ac171e83defce53c523a930b2de3aa130
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/audiotube/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/kde/gear/audiotube/default.nix b/pkgs/kde/gear/audiotube/default.nix
index 1ebd8bbfb3fc..0ac2a0f3ce93 100644
--- a/pkgs/kde/gear/audiotube/default.nix
+++ b/pkgs/kde/gear/audiotube/default.nix
@@ -1,5 +1,6 @@
 {
   mkKdeDerivation,
+  fetchpatch,
   qtdeclarative,
   qtmultimedia,
   qtsvg,
@@ -25,6 +26,16 @@ in
 mkKdeDerivation {
   pname = "audiotube";
 
+  patches = [
+    # https://bugs.kde.org/show_bug.cgi?id=520142
+    # https://github.com/NixOS/nixpkgs/issues/520685
+    (fetchpatch {
+      name = "pybind11-ecm-6.26.patch";
+      url = "https://invent.kde.org/multimedia/audiotube/-/commit/273d9b926dfadb1b85a4a0d21c352bd5968ffa1f.patch";
+      hash = "sha256-V5HghJxKYMRZP4vqIhQZeRveOcfpGXwMMEgSM3ZDbUE=";
+    })
+  ];
+
   extraNativeBuildInputs = [
     ps.pybind11
   ];
