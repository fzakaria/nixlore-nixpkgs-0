From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wcpg: fix build with gcc 15
Date: Tue, 20 Jan 2026 22:40:49 +0000
Message-ID: <482099.patch.6153943cd730@nixpkgs.nixlore.dev>
In-Reply-To: <482099@nixpkgs.nixlore.dev>
References: <482099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482099/commits/6153943cd730abd3f4b0354c474653f56c567473
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wc/wcpg/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/wc/wcpg/package.nix b/pkgs/by-name/wc/wcpg/package.nix
index cd6ce4e045b6..42fbb07d0ce5 100644
--- a/pkgs/by-name/wc/wcpg/package.nix
+++ b/pkgs/by-name/wc/wcpg/package.nix
@@ -35,6 +35,10 @@ stdenv.mkDerivation rec {
     mpfr
   ];
 
+  makeFlags = [
+    "CFLAGS=-std=c17"
+  ];
+
   meta = {
     description = "Worst-Case Peak-Gain library";
     homepage = "https://github.com/fixif/WCPG";
