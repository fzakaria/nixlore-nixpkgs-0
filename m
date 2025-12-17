From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] icoutils: fix build with newer compilers
Date: Wed, 17 Dec 2025 08:36:12 +0000
Message-ID: <471587.patch.89b92dafb2de@nixpkgs.nixlore.dev>
In-Reply-To: <471587@nixpkgs.nixlore.dev>
References: <471587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471587/commits/89b92dafb2deee7fe4bfb35ac9bffd12fddb489a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icoutils/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ic/icoutils/package.nix b/pkgs/by-name/ic/icoutils/package.nix
index e85ef53206a8..b6505b0c768d 100644
--- a/pkgs/by-name/ic/icoutils/package.nix
+++ b/pkgs/by-name/ic/icoutils/package.nix
@@ -25,6 +25,12 @@ stdenv.mkDerivation rec {
       url = "https://git.savannah.nongnu.org/cgit/icoutils.git/patch/?id=aa3572119bfe34484025f37dbbc4d5070f735908";
       hash = "sha256-4YCI+SYT2bCBNegkpN5jcfi6gOeec65TmCABr98HHB4=";
     })
+    # Fix build with GCC 15 / C23.
+    # https://savannah.nongnu.org/bugs/index.php?66812
+    (fetchpatch {
+      url = "https://git.savannah.nongnu.org/cgit/icoutils.git/patch/?id=298da402990ebe1279fb82b63ae2dc66ad78fd36";
+      hash = "sha256-XQXhc1GkKhm4RJZPvkV8DYULziuBo0Dpt6hscM2Qcus=";
+    })
   ];
 
   nativeBuildInputs = [
