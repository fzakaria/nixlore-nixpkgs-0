From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libfaketime: split `doc` & `man` outputs
Date: Fri, 12 Jun 2026 23:15:00 +0000
Message-ID: <531182.patch.e1b1a2cdccc9@nixpkgs.nixlore.dev>
In-Reply-To: <531182@nixpkgs.nixlore.dev>
References: <531182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531182/commits/e1b1a2cdccc95db57900409002a08e5bee979a6e
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

output size changes:
- out: 232K -> 180K
- man: 0 -> 4K
- doc: 0 -> 48K
---
 pkgs/by-name/li/libfaketime/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libfaketime/package.nix b/pkgs/by-name/li/libfaketime/package.nix
index ecdb04678b32..36874a53f40c 100644
--- a/pkgs/by-name/li/libfaketime/package.nix
+++ b/pkgs/by-name/li/libfaketime/package.nix
@@ -26,6 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = hashes.${finalAttrs.version};
   };
 
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+
   patches = [
     ./nix-store-date.patch
   ]
