From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/90] ebtables: unconditionalize patch
Date: Sat, 07 Nov 2026 22:41:35 +0000
Message-ID: <584726.patch.7976810e4521@nixpkgs.nixlore.dev>
In-Reply-To: <584726@nixpkgs.nixlore.dev>
References: <584726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584726/commits/7976810e45213102e4bd9d8e72efc460f9d266e3
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eb/ebtables/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/eb/ebtables/package.nix b/pkgs/by-name/eb/ebtables/package.nix
index c682fc37b5ba..ff7cd35c231e 100644
--- a/pkgs/by-name/eb/ebtables/package.nix
+++ b/pkgs/by-name/eb/ebtables/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   # Fix build with linux-headers 7.3
-  patches = lib.optionals stdenv.hostPlatform.isAarch64 [
+  patches = [
     (fetchpatch {
       url = "https://lore.kernel.org/netfilter-devel/CAD04=wrZafKknWixGGRZWtYD_ydfdL4Uk39s_RkwZ6WUEVATKg@mail.gmail.com/2-0001-include-drop-bundled-copy-of-linux-types.h.patch";
       hash = "sha256-bEOXZTK557fVfRDrgd0RZX2N3XJxJG78S/MnvdG0UqY=";
