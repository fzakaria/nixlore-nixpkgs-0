From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kitinerary: Adapt to Poppler 26.08 API changes
Date: Fri, 30 Oct 2026 10:28:17 +0000
Message-ID: <580914.patch.803ef1096b41@nixpkgs.nixlore.dev>
In-Reply-To: <580914@nixpkgs.nixlore.dev>
References: <580914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580914/commits/803ef1096b415833a0ba56e3644b0510763dc74c
X-GitHub-Login: LRFLEW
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
