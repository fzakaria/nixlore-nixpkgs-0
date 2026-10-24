From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cudatext-gtk: no auto update
Date: Sat, 24 Oct 2026 01:28:33 +0000
Message-ID: <578127.patch.044f00f0fc9c@nixpkgs.nixlore.dev>
In-Reply-To: <578127@nixpkgs.nixlore.dev>
References: <578127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578127/commits/044f00f0fc9c613a2fe9e2c30772db53a828b8b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cudatext-gtk/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/cudatext-gtk/package.nix b/pkgs/by-name/cu/cudatext-gtk/package.nix
index d2afa68f07f1..18d2e4d48182 100644
--- a/pkgs/by-name/cu/cudatext-gtk/package.nix
+++ b/pkgs/by-name/cu/cudatext-gtk/package.nix
@@ -1,3 +1,9 @@
 { cudatext }:
 
-cudatext.override { widgetset = "gtk3"; }
+# nixpkgs-update: no auto update
+(cudatext.override { widgetset = "gtk3"; }).overrideAttrs (oldAttrs: {
+  meta = oldAttrs.meta // {
+    # Re-anchor meta.position here so nixpkgs-update sees the opt-out above.
+    inherit (oldAttrs.meta) description;
+  };
+})
