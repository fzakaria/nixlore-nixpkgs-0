From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monocle: 0.8.0 -> 0.9.0
Date: Fri, 05 Sep 2025 06:19:00 +0000
Message-ID: <440336.patch.0f997b6dfccb@nixpkgs.nixlore.dev>
In-Reply-To: <440336@nixpkgs.nixlore.dev>
References: <440336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440336/commits/0f997b6dfccbc5b1b1ea50c658fe07664fc3990e
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monocle/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/monocle/package.nix b/pkgs/by-name/mo/monocle/package.nix
index 0b80335532fe..aeee1e46833b 100644
--- a/pkgs/by-name/mo/monocle/package.nix
+++ b/pkgs/by-name/mo/monocle/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "monocle";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "bgpkit";
     repo = "monocle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vpGCYU/vW4cQFuAWxa+ZkuKLB4NSs5tPW2iWVE8iPAk=";
+    hash = "sha256-7p7asmCHKFAHElYuRKs6BPG7Al3J36sJEss+hDEVQRI=";
   };
 
-  cargoHash = "sha256-1wouA1REbPHm/v4ZB76gfgDPweNV3nztf6XxKdu42GQ=";
+  cargoHash = "sha256-nGeAHIn076WkVnab7lUn4K1/TQ01Bgk/huxm12pzzkQ=";
 
   # require internet access
   checkFlags = [
@@ -27,6 +27,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=datasets::rpki::validator::tests::test_list_asn"
     "--skip=datasets::rpki::validator::tests::test_list_prefix"
     "--skip=datasets::rpki::validator::tests::test_validation"
+    "--skip=filters::search::tests::test_build_broker_with_filters"
+    "--skip=filters::search::tests::test_pagination_logic"
   ];
 
   doInstallCheck = true;
