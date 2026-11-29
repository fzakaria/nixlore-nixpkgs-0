From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] vips: don't build examples
Date: Sun, 29 Nov 2026 16:23:43 +0000
Message-ID: <595108.patch.a8456fd9a60d@nixpkgs.nixlore.dev>
In-Reply-To: <595108@nixpkgs.nixlore.dev>
References: <595108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595108/commits/a8456fd9a60d1509f46d4e2afa0ad7fc24d77de8
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vips/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index b9125fd32bd5..a75084bf7368 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -139,6 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "pdfium" false)
     (lib.mesonEnable "nifti" false)
     (lib.mesonEnable "spng" false) # we want to use libpng
+    (lib.mesonBool "examples" false)
     (lib.mesonEnable "introspection" withIntrospection)
   ]
   ++ lib.optional withDevDoc (lib.mesonBool "docs" true)
