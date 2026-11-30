From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] w3m: use /etc as the sysconfdir
Date: Mon, 30 Nov 2026 09:59:27 +0000
Message-ID: <595488.patch.228e5de5bf65@nixpkgs.nixlore.dev>
In-Reply-To: <595488@nixpkgs.nixlore.dev>
References: <595488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595488/commits/228e5de5bf651ffe7515bb7b57ac32acffa362a9
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/w3/w3m/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/w3/w3m/package.nix b/pkgs/by-name/w3/w3m/package.nix
index 950e62a4e4cd..84c2282e5db9 100644
--- a/pkgs/by-name/w3/w3m/package.nix
+++ b/pkgs/by-name/w3/w3m/package.nix
@@ -104,6 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
   hardeningDisable = [ "format" ];
 
   configureFlags = [
+    "--sysconfdir=/etc"
     "--with-ssl=${openssl.dev}"
     "--with-gc=${boehmgc.dev}"
     # The code won't compile in c23 mode.
