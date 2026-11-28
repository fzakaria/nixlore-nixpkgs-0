From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcachefs-tools: fix statx build on musl
Date: Sat, 28 Nov 2026 17:11:06 +0000
Message-ID: <594641.patch.6cc5add6cc0b@nixpkgs.nixlore.dev>
In-Reply-To: <594641@nixpkgs.nixlore.dev>
References: <594641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594641/commits/6cc5add6cc0b1f22532b4a36ad34d7eaaac03cdd
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bcachefs-tools/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index 58debff2a0e1..ca3d72ea421f 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -42,12 +42,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-H8uzTohV30NU1wYhr/WXN76g1zDqGEzRE5QZcmcM7Jc=";
   };
 
-  # Fix build with linux-headers 7.3
   patches = [
+    # Fix build with linux-headers 7.3
     (fetchpatch {
       url = "https://github.com/koverstreet/bcachefs-tools/commit/adef3bf68249ac674ddc2cbdfe8c7d0d153e15a8.diff";
       hash = "sha256-nQsL+1fTQ4ltVyTIwIpO9z9nS66Dtr6WTepBZQ0phL8=";
     })
+    # Fix build on musl
+    (fetchpatch {
+      url = "https://github.com/koverstreet/bcachefs-tools/commit/81ccf018e0d863447d43362e63a9be96eff081a3.diff";
+      hash = "sha256-82/jWfLM0weBExWD9gcM9lMbMJ3gtkitBkcN20zlRrc=";
+    })
   ];
 
   cargoDeps = rustPlatform.fetchCargoVendor {
