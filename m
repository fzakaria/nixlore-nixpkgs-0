From: "DeimElias" <deimelias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cups-zj-58:"2018-02-22" -> "2019-02-28"
Date: Thu, 16 Oct 2025 21:13:34 +0000
Message-ID: <452734.patch.857beb6d531e@nixpkgs.nixlore.dev>
In-Reply-To: <452734@nixpkgs.nixlore.dev>
References: <452734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452734/commits/857beb6d531e914028559ee1452740058ebc2b9c
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-zj-58/package.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cu/cups-zj-58/package.nix b/pkgs/by-name/cu/cups-zj-58/package.nix
index a356f595383f..c2b92a7f6fc0 100644
--- a/pkgs/by-name/cu/cups-zj-58/package.nix
+++ b/pkgs/by-name/cu/cups-zj-58/package.nix
@@ -3,31 +3,42 @@
   stdenv,
   fetchFromGitHub,
   cups,
+  cmake,
+  pkg-config,
 }:
 
 stdenv.mkDerivation {
   pname = "cups-zj-58";
-  version = "2018-02-22";
+  version = "2019-04-28";
 
   src = fetchFromGitHub {
     owner = "klirichek";
     repo = "zj-58";
-    rev = "e4212cd702113a4bd4d7013744291c9f60bc5273";
-    sha256 = "1w2qkspm4qqg5h8n6gmakzhiww7gag64chvy9kf89xsl3wsyp6pi";
+    rev = "64743565df4379098b68a197d074c86617a8fc0a";
+    sha256 = "sha256-4l9NRfp0hiPDC6dtFsq7jLf0Gn9tktGy6oZ4GHxSfbw=";
   };
 
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
   buildInputs = [ cups ];
 
   installPhase = ''
+    install -D ppd/zj80.ppd $out/share/cups/model/zjiang/zj80.ppd
+    install -D ppd/zj58.ppd $out/share/cups/model/zjiang/zj58.ppd
     install -D rastertozj $out/lib/cups/filter/rastertozj
-    install -D ZJ-58.ppd $out/share/cups/model/zjiang/ZJ-58.ppd
   '';
 
   meta = with lib; {
     description = "CUPS filter for thermal printer Zjiang ZJ-58";
     homepage = "https://github.com/klirichek/zj-58";
     platforms = platforms.linux;
-    maintainers = with maintainers; [ makefu ];
+    maintainers = with maintainers; [
+      makefu
+      deimelias
+    ];
     license = licenses.bsd2;
   };
 }
