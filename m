From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librice: 0.3.0 -> 0.4.3
Date: Tue, 07 Apr 2026 11:14:45 +0000
Message-ID: <507569.patch.d33eaecdad27@nixpkgs.nixlore.dev>
In-Reply-To: <507569@nixpkgs.nixlore.dev>
References: <507569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507569/commits/d33eaecdad273685259f4c26d5e48e32415d9d6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librice/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/librice/package.nix b/pkgs/by-name/li/librice/package.nix
index 464ccad81ed0..a4028f2e0195 100644
--- a/pkgs/by-name/li/librice/package.nix
+++ b/pkgs/by-name/li/librice/package.nix
@@ -11,22 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "librice";
-  # Cannot bump to 0.4.0 because it breaks webkitgtk_4_1's enableExperimental build.
-  # /build/webkitgtk-2.52.1/Source/WebCore/platform/rice/GRefPtrRice.h:34:47: error: use of undeclared identifier 'rice_turn_config_ref'; did you mean 'rice_turn_config_free'?
-  # 34 | WTF_DEFINE_GREF_TRAITS_INLINE(RiceTurnConfig, rice_turn_config_ref, rice_turn_config_unref)
-  #    |                                               ^~~~~~~~~~~~~~~~~~~~
-  #    |                                               rice_turn_config_free
-  # Unpin when https://gitlab.gnome.org/GNOME/gnome-build-meta/-/blob/gnome-50/elements/sdk/librice.bst moves to newer version.
-  version = "0.3.0";
+  # Update when https://gitlab.gnome.org/GNOME/gnome-build-meta/-/blob/gnome-50/elements/sdk/librice.bst moves to newer version.
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "ystreet";
     repo = "librice";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CM+YoeVdWfnT/RjkHP0ILwMOkFEylFaN83B71r+S5Ik=";
+    hash = "sha256-VBbqRBzRifXtDUuvoOEwzvkyqgWSH+pw309uQiUzQsI=";
   };
 
-  cargoHash = "sha256-GNqzAFAnOYP5tCE4qb9F9XAlinX1xV4QyBWJjqXb5VE=";
+  cargoHash = "sha256-lrg21Bd+xK3xDGBjVUD+Q5m/EBIXe5po2TBsOenY8vE=";
 
   nativeBuildInputs = [
     cargo-c
