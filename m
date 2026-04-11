From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ioq3-scion: fix build with gcc15
Date: Sat, 11 Apr 2026 06:19:15 +0000
Message-ID: <508852.patch.0bd69584847b@nixpkgs.nixlore.dev>
In-Reply-To: <508852@nixpkgs.nixlore.dev>
References: <508852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508852/commits/0bd69584847b63747c9dea12518812ca2323ce02
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/ioq3-scion/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/io/ioq3-scion/package.nix b/pkgs/by-name/io/ioq3-scion/package.nix
index b4960e84e9fc..c054f1cc3b50 100644
--- a/pkgs/by-name/io/ioq3-scion/package.nix
+++ b/pkgs/by-name/io/ioq3-scion/package.nix
@@ -18,8 +18,11 @@ ioquake3.overrideAttrs (old: {
     rev = "a21c257b9ad1d897f6c31883511c3f422317aa0a";
     hash = "sha256-CBy3Av/mkFojXr0tAXPRWKwLeQJPebazXQ4wzKEmx0I=";
   };
+  # gcc15
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
   meta = {
     description = "ioquake3 with support for path aware networking";
     maintainers = with lib.maintainers; [ matthewcroughan ];
+    platforms = lib.platforms.linux;
   };
 })
