From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages.dolphin: cherry-pick security fix
Date: Fri, 01 May 2026 05:24:29 +0000
Message-ID: <515303.patch.ce983e72382e@nixpkgs.nixlore.dev>
In-Reply-To: <515303@nixpkgs.nixlore.dev>
References: <515303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515303/commits/ce983e72382e51f7d99882a7ce55ea71398efaf5
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #514681
---
 pkgs/kde/gear/dolphin/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/kde/gear/dolphin/default.nix b/pkgs/kde/gear/dolphin/default.nix
index aed6e4a7bbe1..65c7c8a85e1e 100644
--- a/pkgs/kde/gear/dolphin/default.nix
+++ b/pkgs/kde/gear/dolphin/default.nix
@@ -1,10 +1,16 @@
 {
   mkKdeDerivation,
+  fetchpatch,
   qtmultimedia,
 }:
 mkKdeDerivation {
   pname = "dolphin";
   patches = [
+    # https://kde.org/info/security/advisory-20260427-2.txt
+    (fetchpatch {
+      url = "https://invent.kde.org/system/dolphin/-/commit/42f099a5ba10e8948cae8f7e364c94129131326c.diff";
+      hash = "sha256-DethSnRpjD2rado9/Isdod6fl4hfH3rvL7Pfr+mZ5QU=";
+    })
     # backported fix for https://bugs.kde.org/show_bug.cgi?id=451050
     ./dolphin-samba-crash-fix.patch
   ];
