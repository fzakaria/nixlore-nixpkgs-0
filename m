From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wch-isp: 0.4.1 -> 0.5.0
Date: Sun, 29 Mar 2026 20:05:35 +0000
Message-ID: <504793.patch.fd643e0ec095@nixpkgs.nixlore.dev>
In-Reply-To: <504793@nixpkgs.nixlore.dev>
References: <504793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504793/commits/fd643e0ec095920f5332e8fffaf5ba94e8215be7
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.sr.ht/~jmaselbas/wch-isp/log/v0.5.0
---
 pkgs/by-name/wc/wch-isp/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wc/wch-isp/package.nix b/pkgs/by-name/wc/wch-isp/package.nix
index e2e3dcfa1eca..2ba5a33082e8 100644
--- a/pkgs/by-name/wc/wch-isp/package.nix
+++ b/pkgs/by-name/wc/wch-isp/package.nix
@@ -3,21 +3,25 @@
   stdenv,
   fetchFromSourcehut,
   pkg-config,
+  scdoc,
   libusb1,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wch-isp";
-  version = "0.4.1";
+  version = "0.5.0";
 
   src = fetchFromSourcehut {
     owner = "~jmaselbas";
     repo = "wch-isp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-JB7cvZPzRhYJ8T3QJkguHOzZFrLOft5rRz0F0sVav/k=";
+    hash = "sha256-4IY3obL/Udw+e3m7LWkRZxVzZxl+hTc4B8ui4dmWOCE=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    scdoc
+  ];
   buildInputs = [ libusb1 ];
 
   installFlags = [
