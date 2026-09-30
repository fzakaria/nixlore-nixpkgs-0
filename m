From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enroot: fix build
Date: Wed, 30 Sep 2026 14:35:50 +0000
Message-ID: <568677.patch.138fbf471842@nixpkgs.nixlore.dev>
In-Reply-To: <568677@nixpkgs.nixlore.dev>
References: <568677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568677/commits/138fbf47184267d5d5d81778d73b1c97315337cc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enroot/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/enroot/package.nix b/pkgs/by-name/en/enroot/package.nix
index 23012ad74ae0..d61233563d38 100644
--- a/pkgs/by-name/en/enroot/package.nix
+++ b/pkgs/by-name/en/enroot/package.nix
@@ -11,6 +11,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "enroot";
   version = "4.2.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "enroot";
@@ -21,7 +24,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace Makefile \
-      --replace-fail 'git submodule update' 'echo git submodule update'
+      --replace-fail \
+        'git submodule update' \
+        'echo git submodule update'
+  ''
+  # GCC >= 16 implicitly links `-latomic_asneeded`, which does not exist in the musl sysroot
+  + lib.optionalString (stdenv.cc.isGNU && (lib.versionAtLeast stdenv.cc.version "16")) ''
+    substituteInPlace Makefile \
+      --replace-fail \
+        '$(UTILS): LDFLAGS     += -pie -static-pie' \
+        '$(UTILS): LDFLAGS     += -pie -static-pie -fno-link-libatomic'
   '';
 
   makeTarget = "install";
