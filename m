From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openssh_hpn: 10.5p1 -> 10.6p2
Date: Thu, 05 Nov 2026 14:52:17 +0000
Message-ID: <583649.patch.f36cde94ec21@nixpkgs.nixlore.dev>
In-Reply-To: <583649@nixpkgs.nixlore.dev>
References: <583649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583649/commits/f36cde94ec212f8dfe06394dce64ce188cf44bad
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a6e1243cf65886b6f8e531372e585a78f08ea897)
---
 pkgs/tools/networking/openssh/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index 3c02883b9fb5..5528c38b9e89 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -40,17 +40,17 @@ in
 
   openssh_hpn = common rec {
     pname = "openssh-with-hpn";
-    version = "10.5p1";
+    version = "10.6p2";
     extraDesc = " with high performance networking patches";
 
     src = fetchurl {
       url = urlFor version;
-      hash = "sha256-1E0oqDnqna+WnMaRUP3lmRCys5Nh2tgaO9bL0ZIY2xE=";
+      hash = "sha256-muRIcgkM8vBrPPn/FH5/FvMJZxNAdj7S+ZJIOYrinVs=";
     };
 
     extraPatches =
       let
-        urlBase = "https://raw.githubusercontent.com/freebsd/freebsd-ports/b6e1767f0a502a384a7b9270a89123775a4bdc21/security/openssh-portable/files";
+        urlBase = "https://raw.githubusercontent.com/freebsd/freebsd-ports/b8d0a9401efe21977c43c0f60cf534042a070f56/security/openssh-portable/files";
         noBlocklistdHpnGluePatch = "${urlBase}/extra-patch-no-blocklistd-hpn-glue";
         hpnPatch = "${urlBase}/extra-patch-hpn";
       in
@@ -63,7 +63,7 @@ in
           name = "ssh-no-blocklistd-hpn-glue.patch";
           url = noBlocklistdHpnGluePatch;
           extraPrefix = "";
-          hash = "sha256-+AeJ9fLmmT/P07JZvGaXpNft+2F9PoFsbzr+s9wfdro=";
+          hash = "sha256-QiPBQrcAQfFaFoTxY+mHoRO39+WTN1xTObEfE0i4mBM=";
         })
 
         # HPN Patch from FreeBSD ports
@@ -72,7 +72,7 @@ in
           url = hpnPatch;
           stripLen = 1;
           excludes = [ "channels.c" ];
-          hash = "sha256-Hq30DZ5i32aHalliyjdELe91aMDTT7/vAANY8RVn6B4=";
+          hash = "sha256-ZUDAELNCm71+/EzOwoGjvy6tt/HuIuum3DwfPL7ALsQ=";
         })
 
         (fetchpatch {
