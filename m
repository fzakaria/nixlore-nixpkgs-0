From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recordbox: fix build failure with rustc 1.96.0+
Date: Fri, 04 Sep 2026 15:33:17 +0000
Message-ID: <559939.patch.83c56459ad96@nixpkgs.nixlore.dev>
In-Reply-To: <559939@nixpkgs.nixlore.dev>
References: <559939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559939/commits/83c56459ad96cd234bf0df29041481fe01c78e29
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recordbox/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/re/recordbox/package.nix b/pkgs/by-name/re/recordbox/package.nix
index 077143cee220..aae0f4cfb418 100644
--- a/pkgs/by-name/re/recordbox/package.nix
+++ b/pkgs/by-name/re/recordbox/package.nix
@@ -37,6 +37,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-HskhMZy8y61c/j/F5e5aM41AQ8t+TCUq/iY23SFB92o=";
   };
 
+  postPatch = ''
+    # With rustc of version 1.96.0 or later, the following error will occur:
+    # `error[E0446]: private type `LyricsSaveDestination` in public interface`.
+    # See also the upstream issue <https://codeberg.org/edestcroix/Recordbox/issues/258>.
+    sed -i 's/enum LyricsSaveDestination/pub enum LyricsSaveDestination/' src/lyrics/edit_dialog.rs
+  '';
+
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
     hash = "sha256-xHukIMUG5himj1umKn+IKM7kJ29MH/pt/jPEHd2EeT0=";
