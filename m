From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] isso: remove unused patch
Date: Mon, 21 Sep 2026 16:53:21 +0000
Message-ID: <565604.patch.3e448d2d432b@nixpkgs.nixlore.dev>
In-Reply-To: <565604@nixpkgs.nixlore.dev>
References: <565604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565604/commits/3e448d2d432bbdf0afe635c79fdc88c9a1bd312f
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isso/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/is/isso/package.nix b/pkgs/by-name/is/isso/package.nix
index 51f0ae57deb2..0ffaead83077 100644
--- a/pkgs/by-name/is/isso/package.nix
+++ b/pkgs/by-name/is/isso/package.nix
@@ -31,9 +31,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   postPatch = ''
-    # Remove when https://github.com/isso-comments/isso/pull/973 is available.
-    substituteInPlace isso/tests/test_comments.py \
-      --replace "self.client.delete_cookie('localhost.local', '1')" "self.client.delete_cookie(key='1', domain='localhost')"
     # Remove test for (misaka) outdated alternative to mistune
     # so we can drop misaka from nixpkgs.
     rm isso/tests/test_html_misaka.py
