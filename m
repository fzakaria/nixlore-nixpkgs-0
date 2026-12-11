From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kdenlive: backport fix for startup crash
Date: Fri, 11 Dec 2026 09:34:14 +0000
Message-ID: <600703.patch.09617a5448ab@nixpkgs.nixlore.dev>
In-Reply-To: <600703@nixpkgs.nixlore.dev>
References: <600703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600703/commits/09617a5448abf6e061d5237d5741effd7fdb0ae9
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As recommended by upstream.
---
 pkgs/kde/gear/kdenlive/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
index 0b2cac5cb2bf..885abc083549 100644
--- a/pkgs/kde/gear/kdenlive/default.nix
+++ b/pkgs/kde/gear/kdenlive/default.nix
@@ -34,6 +34,12 @@ mkKdeDerivation {
       url = "https://invent.kde.org/multimedia/kdenlive/-/commit/ef54398259f2af1d29095a798cab48ca4c52f141.diff";
       hash = "sha256-/h7LfMBackdbWPNc10Baaa1gWg2LjnHfMwal26AVTtU=";
     })
+
+    # Backport fix for startup crash under some conditions
+    (fetchpatch {
+      url = "https://invent.kde.org/multimedia/kdenlive/-/commit/556515edf3fabf57e7d4c292228454f8749b161d.diff";
+      hash = "sha256-gtCNFLJDpEBuHBnHE+nI4OBPtulh7QGy/BD07aiqrng=";
+    })
   ];
 
   extraCmakeFlags = [
