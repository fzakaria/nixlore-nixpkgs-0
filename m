From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] kdePackages.kitinerary: Adapt to Poppler 26.08 API changes
Date: Mon, 02 Nov 2026 13:12:19 +0000
Message-ID: <582228.patch.803ef1096b41@nixpkgs.nixlore.dev>
In-Reply-To: <582228@nixpkgs.nixlore.dev>
References: <582228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582228/commits/803ef1096b415833a0ba56e3644b0510763dc74c
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: this patch is included in versions 26.07.80 and newer
---
 pkgs/kde/gear/kitinerary/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/kde/gear/kitinerary/default.nix b/pkgs/kde/gear/kitinerary/default.nix
index 28710c095fcc..0553999fbf87 100644
--- a/pkgs/kde/gear/kitinerary/default.nix
+++ b/pkgs/kde/gear/kitinerary/default.nix
@@ -6,6 +6,7 @@
   poppler,
   libphonenumber,
   protobuf,
+  fetchpatch2,
 }:
 mkKdeDerivation {
   pname = "kitinerary";
@@ -18,4 +19,12 @@ mkKdeDerivation {
     libphonenumber
     protobuf
   ];
+
+  patches = [
+    # Adapt to Poppler 26.08 API changes (https://invent.kde.org/pim/kitinerary/-/commit/4b045ba2c8b2bda899a7ef77a3a68666d62a8423)
+    (fetchpatch2 {
+      url = "https://invent.kde.org/pim/kitinerary/-/commit/4b045ba2c8b2bda899a7ef77a3a68666d62a8423.patch";
+      hash = "sha256-3K4uaY1z8Iy7jIBwAz883nfZMpdY2ojQOZOcV+HqgGg=";
+    })
+  ];
 }
