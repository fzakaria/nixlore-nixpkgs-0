From: "ProggerX" <88623613+ProggerX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vitetris: disable "fortify" hardening
Date: Sat, 22 Aug 2026 23:33:03 +0000
Message-ID: <555544.patch.6ebc7288fb0a@nixpkgs.nixlore.dev>
In-Reply-To: <555544@nixpkgs.nixlore.dev>
References: <555544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555544/commits/6ebc7288fb0ac1924cfca356164dccd88e33e9bf
X-GitHub-Login: ProggerX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vitetris/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vitetris/package.nix b/pkgs/by-name/vi/vitetris/package.nix
index 0e759dfc0dfa..72501f150e62 100644
--- a/pkgs/by-name/vi/vitetris/package.nix
+++ b/pkgs/by-name/vi/vitetris/package.nix
@@ -15,7 +15,10 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-Rbfa2hD67RGmInfWwYD4SthL8lm5bGSBi3oudV5hAao=";
   };
 
-  hardeningDisable = [ "format" ];
+  hardeningDisable = [
+    "format"
+    "fortify"
+  ];
 
   makeFlags = [
     "INSTALL=install"
