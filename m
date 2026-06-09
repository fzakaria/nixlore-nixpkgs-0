From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] duperemove: split `man` output
Date: Tue, 09 Jun 2026 14:03:02 +0000
Message-ID: <529955.patch.048399bfe2ed@nixpkgs.nixlore.dev>
In-Reply-To: <529955@nixpkgs.nixlore.dev>
References: <529955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529955/commits/048399bfe2ed18d01aeecb8495bf31bf72ffb67c
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duperemove/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/du/duperemove/package.nix b/pkgs/by-name/du/duperemove/package.nix
index 09829ecc9f63..829d63ff657a 100644
--- a/pkgs/by-name/du/duperemove/package.nix
+++ b/pkgs/by-name/du/duperemove/package.nix
@@ -25,6 +25,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Y3HIqq61bLfZi4XR2RtSyuCPmcWrTxeWvqpTh+3hUjc=";
   };
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   postPatch = ''
     substituteInPlace util.c --replace \
       "lscpu" "${lib.getBin util-linux}/bin/lscpu"
