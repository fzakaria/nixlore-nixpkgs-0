From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xautocfg: fix build
Date: Wed, 11 Nov 2026 21:13:56 +0000
Message-ID: <586908.patch.0761477e1daf@nixpkgs.nixlore.dev>
In-Reply-To: <586908@nixpkgs.nixlore.dev>
References: <586908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586908/commits/0761477e1dafffeaff43e54186766a8003863cdd
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetch patch from upstream that's not yet in any tag.

See: https://github.com/SFTtech/xautocfg/pull/9
---
 pkgs/by-name/xa/xautocfg/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/xa/xautocfg/package.nix b/pkgs/by-name/xa/xautocfg/package.nix
index 836bcd4bafff..6577b1fa35a0 100644
--- a/pkgs/by-name/xa/xautocfg/package.nix
+++ b/pkgs/by-name/xa/xautocfg/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   libx11,
   libxi,
 }:
@@ -17,6 +18,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-NxfuBknNRicmEAPBeMaNb57gpM0y0t+JmNMKpSNzlQM=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/SFTtech/xautocfg/commit/7ffc353ebee60471cf6f6a377e7d689006acfd40.patch";
+      hash = "sha256-ChY80PnV4fukXlK9yDn/7Ofy3LRwbCw557dN+86n/no=";
+    })
+  ];
+
   buildInputs = [
     libx11
     libxi
