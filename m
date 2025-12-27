From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acct: fix gcc 15 build by adding debian patch
Date: Sat, 27 Dec 2025 14:12:39 +0000
Message-ID: <474560.patch.13e32102fff3@nixpkgs.nixlore.dev>
In-Reply-To: <474560@nixpkgs.nixlore.dev>
References: <474560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474560/commits/13e32102fff3eb33c673e0db22f77ef69f047413
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acct/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ac/acct/package.nix b/pkgs/by-name/ac/acct/package.nix
index 8fb0cb755837..6457cb539a98 100644
--- a/pkgs/by-name/ac/acct/package.nix
+++ b/pkgs/by-name/ac/acct/package.nix
@@ -21,6 +21,12 @@ stdenv.mkDerivation rec {
       url = "https://src.fedoraproject.org/rpms/psacct/raw/rawhide/f/psacct-6.6.4-sprintf-buffer-overflow.patch";
       hash = "sha256-l74tLIuhpXj+dIA7uAY9L0qMjQ2SbDdc+vjHMyVouFc=";
     })
+    # fix build with C23
+    #    error: passing argument 4 of 'qsort' from incompatible pointer type
+    (fetchpatch2 {
+      url = "https://salsa.debian.org/abower/acct/-/raw/7aeb2192d729bcd4583a75765add28c65a7fcf47/debian/patches/Fix-FTBFS-with-C23.patch";
+      hash = "sha256-q1LtmhYopgSWIzIoONbKjgigIBU+LPvSvtUM3iL36c0=";
+    })
   ];
 
   meta = {
