From: "DerGrumpf" <phil.keier@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gs1200-exporter: 2.11.12 -> 2.11.13
Date: Wed, 17 Jun 2026 19:35:31 +0000
Message-ID: <532759.patch.b345162d154b@nixpkgs.nixlore.dev>
In-Reply-To: <532759@nixpkgs.nixlore.dev>
References: <532759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532759/commits/b345162d154b432eb6c7c813590e9fcae01396bc
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gs1200-exporter/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gs/gs1200-exporter/package.nix b/pkgs/by-name/gs/gs1200-exporter/package.nix
index bbbec26d705a..25d6bdf1ac7f 100644
--- a/pkgs/by-name/gs/gs1200-exporter/package.nix
+++ b/pkgs/by-name/gs/gs1200-exporter/package.nix
@@ -6,15 +6,18 @@
 }:
 buildGoModule rec {
   pname = "gs1200-exporter";
-  version = "2.11.12";
+  version = "2.11.13";
   __structuredAttrs = true;
   src = fetchFromGitHub {
     owner = "robinelfrink";
     repo = "gs1200-exporter";
     tag = "v${version}";
-    hash = "sha256-8s2VgaqYXp9PN2oNU/sWpjQjDPSWolbWEVSZcx9Lh3M=";
+    hash = "sha256-s+CdJBa9k4DBYBiwEAtWJz1r6DvDQtZR+dEB3FBSu3g=";
   };
-  vendorHash = "sha256-204bFaywOolKVNoeH/w72Ba1PYAVgQawEmlaEXgRaRY=";
+  vendorHash = "sha256-R8is2TM2npCY1eOTRsL1spTJWf/KiBqHpjr4EjraLeU=";
+  postPatch = ''
+    substituteInPlace go.mod --replace-fail "go 1.26.4" "go 1.26.3"
+  '';
   passthru.tests = {
     inherit (nixosTests) gs1200-exporter;
   };
