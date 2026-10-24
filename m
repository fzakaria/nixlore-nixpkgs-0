From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cudatext-qt: no auto update
Date: Sat, 24 Oct 2026 01:28:34 +0000
Message-ID: <578127.patch.f69cb4f6728f@nixpkgs.nixlore.dev>
In-Reply-To: <578127@nixpkgs.nixlore.dev>
References: <578127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578127/commits/f69cb4f6728fbaf165009897048a2dbe495790b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cudatext-qt/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/cudatext-qt/package.nix b/pkgs/by-name/cu/cudatext-qt/package.nix
index dfed1f03a38b..5629aae31ebe 100644
--- a/pkgs/by-name/cu/cudatext-qt/package.nix
+++ b/pkgs/by-name/cu/cudatext-qt/package.nix
@@ -1,3 +1,9 @@
 { cudatext }:
 
-cudatext.override { widgetset = "qt5"; }
+# nixpkgs-update: no auto update
+(cudatext.override { widgetset = "qt5"; }).overrideAttrs (oldAttrs: {
+  meta = oldAttrs.meta // {
+    # Re-anchor meta.position here so nixpkgs-update sees the opt-out above.
+    inherit (oldAttrs.meta) description;
+  };
+})
