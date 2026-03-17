From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozjpeg: set mainProgram to `cjpeg`
Date: Tue, 17 Mar 2026 14:54:46 +0000
Message-ID: <500744.patch.5113b20c7d2e@nixpkgs.nixlore.dev>
In-Reply-To: <500744@nixpkgs.nixlore.dev>
References: <500744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500744/commits/5113b20c7d2e41c66f660a77c4d034bfe020ee85
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozjpeg/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mo/mozjpeg/package.nix b/pkgs/by-name/mo/mozjpeg/package.nix
index cc63ebf9abc8..7db981dfee85 100644
--- a/pkgs/by-name/mo/mozjpeg/package.nix
+++ b/pkgs/by-name/mo/mozjpeg/package.nix
@@ -48,6 +48,12 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/mozilla/mozjpeg";
     license = lib.licenses.bsd3;
+    # Houses multiple utilities but you're most likely to want to encode a JPEG
+    # with this as that's the primary purpose of the entire project: encode
+    # JPEGs better. Technically there is also `djpeg` but it's not officially
+    # supported:
+    # https://github.com/mozilla/mozjpeg/issues/309#issuecomment-440674126
+    mainProgram = "cjpeg";
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
