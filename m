From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncmpcpp: fix finding boost
Date: Mon, 28 Jul 2025 17:49:55 +0000
Message-ID: <429146.patch.353d0c5434c9@nixpkgs.nixlore.dev>
In-Reply-To: <429146@nixpkgs.nixlore.dev>
References: <429146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429146/commits/353d0c5434c9dc7a4b76ed1924913bbb3e482ade
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See other commits with the same message.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/nc/ncmpcpp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nc/ncmpcpp/package.nix b/pkgs/by-name/nc/ncmpcpp/package.nix
index d9343c17ccc7..af22c8f658be 100644
--- a/pkgs/by-name/nc/ncmpcpp/package.nix
+++ b/pkgs/by-name/nc/ncmpcpp/package.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation rec {
     (lib.withFeature visualizerSupport "fftw")
     (lib.enableFeature clockSupport "clock")
     (lib.withFeature taglibSupport "taglib")
+    (lib.withFeatureAs true "boost" boost.dev)
   ];
 
   nativeBuildInputs = [
