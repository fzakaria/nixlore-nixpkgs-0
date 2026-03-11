From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] k2tf: 0.7.0 -> 0.8.0
Date: Wed, 11 Mar 2026 03:57:35 +0000
Message-ID: <498716.patch.7914f932bc21@nixpkgs.nixlore.dev>
In-Reply-To: <498716@nixpkgs.nixlore.dev>
References: <498716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498716/commits/7914f932bc211341c56dfb039308522beffdd4af
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/k2/k2tf/package.nix | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/k2/k2tf/package.nix b/pkgs/by-name/k2/k2tf/package.nix
index 1eb095f0c664..5978085a74e2 100644
--- a/pkgs/by-name/k2/k2tf/package.nix
+++ b/pkgs/by-name/k2/k2tf/package.nix
@@ -2,30 +2,23 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  fetchpatch,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "k2tf";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "sl1pm4t";
     repo = "k2tf";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-zkkRzCTZCvbwBj4oIhTo5d3PvqLMJPzT3zV9jU3PEJs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LoYlX2kAfzI0GMUbBtvuOinDzvoHABKEaGhipe16FeA=";
   };
 
-  patches = [
-    # update dependencies
-    # https://github.com/sl1pm4t/k2tf/pull/111
-    (fetchpatch {
-      url = "https://github.com/sl1pm4t/k2tf/commit/7e7b778eeb80400cb0dadb1cdea4e617b5738147.patch";
-      hash = "sha256-ZGQUuH7u3aNLml6rvOzOxVwSTlbhZLknXbHKeY4lp00=";
-    })
-  ];
+  proxyVendor = true;
+  vendorHash = "sha256-h8ph8K/4luTUCkx5X1iakTubF651HblGDN4G1EtSKeE=";
 
-  vendorHash = "sha256-yGuoE1bgwVHk3ym382OC93me9HPlVoNgGo/3JROVC2E=";
+  subPackages = [ "." ];
 
   ldflags = [
     "-s"
