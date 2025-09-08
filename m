From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xlayoutdisplay: fix build
Date: Mon, 08 Sep 2025 18:58:25 +0000
Message-ID: <441276.patch.a373810abec2@nixpkgs.nixlore.dev>
In-Reply-To: <441276@nixpkgs.nixlore.dev>
References: <441276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441276/commits/a373810abec26750bbdc372b4c160dd97e799e9a
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xlayoutdisplay/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/xl/xlayoutdisplay/package.nix b/pkgs/by-name/xl/xlayoutdisplay/package.nix
index 03d32d6ee66a..bbc6c5e58966 100644
--- a/pkgs/by-name/xl/xlayoutdisplay/package.nix
+++ b/pkgs/by-name/xl/xlayoutdisplay/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   pkg-config,
   xorg,
   boost,
@@ -19,6 +20,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-A37jFhVTW/3QNEf776Oi3ViRK+ebOPRTsEQqdmNhA7E=";
   };
 
+  patches = [
+    # https://github.com/alex-courtis/xlayoutdisplay/pull/34
+    (fetchpatch2 {
+      name = "cpp-version.patch";
+      url = "https://github.com/alex-courtis/xlayoutdisplay/commit/56983b45070edde78cc816d9cff4111315e94a7a.patch";
+      hash = "sha256-zd28Nkw8Kmm20zGT6wvdBHcHfE4p+RFotUO9zJwPQMc=";
+    })
+  ];
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = with xorg; [
     libX11
