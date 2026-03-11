From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] intel-oneapi.base: fix failing build
Date: Wed, 11 Mar 2026 04:25:46 +0000
Message-ID: <498719.patch.19e3d0e5cf87@nixpkgs.nixlore.dev>
In-Reply-To: <498719@nixpkgs.nixlore.dev>
References: <498719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498719/commits/19e3d0e5cf87b81f39ce2e831a1401a3e2dfbfff
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package depended on `mesa`. This dependency got removed in treewide commit 520e2f2,
breaking the package. This commit reintroduces just the specific part that mesa was pulled in for: `libgbm`.
---
 pkgs/development/libraries/intel-oneapi/base.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/intel-oneapi/base.nix b/pkgs/development/libraries/intel-oneapi/base.nix
index 4a2ba3b92766..beb2b1878f3d 100644
--- a/pkgs/development/libraries/intel-oneapi/base.nix
+++ b/pkgs/development/libraries/intel-oneapi/base.nix
@@ -27,6 +27,7 @@
   gtk3,
   pango,
   cairo,
+  libgbm,
   expat,
   libxkbcommon,
   eudev,
@@ -103,6 +104,7 @@ intel-oneapi.mkIntelOneApi (finalAttrs: {
       nss
       dbus
       cups
+      libgbm
       expat
       libxkbcommon
       eudev
@@ -154,6 +156,7 @@ intel-oneapi.mkIntelOneApi (finalAttrs: {
       gtk3
       pango
       cairo
+      libgbm
       expat
       libxkbcommon
       eudev
