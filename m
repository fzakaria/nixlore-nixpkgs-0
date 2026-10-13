From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] xen: patch with XSA-520
Date: Tue, 13 Oct 2026 12:48:06 +0000
Message-ID: <573586.patch.32247b0a3ecc@nixpkgs.nixlore.dev>
In-Reply-To: <573586@nixpkgs.nixlore.dev>
References: <573586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573586/commits/32247b0a3ecc8cb2ee16b32cb1a5f47db2de56a1
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

           Xen Security Advisory CVE-2026-102700 / XSA-520

      gnttab: cache-flush handling may cause page reference leak

With its original introduction, GNTTAB_cache_flush was made available
uniformly.  XSA-232 (CVE-2017-14318) then covered an omitted NULL
pointer check, yet the addition of that check failed to adjust the
subsequent error path.  That error path fails to drop a page reference in
case the specified page is owned by a special system domain (DOM_IO and
DOM_COW are system domains which can have memory pages assigned to them.)

The most likely outcome is Denial of Service (DoS) of either Domain 0
(then likely affecting the entire host) or of another domain.

https://xenbits.xenproject.org/xsa/advisory-520.html

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 708943fc9a27..922824b9b8f1 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -259,6 +259,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://xenbits.xenproject.org/xsa/xsa519-2.patch";
       hash = "sha256-dycKGN8YptATwc2bF/q+GOx3pGm/GXIv5On0BJnUgDc=";
     })
+
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa520.patch";
+      hash = "sha256-E2m+OOm7slNFV8t6Yhvbfn7FtBRE63GkCXMImQkDpnc=";
+    })
   ]
   ++ optionals (versionOlder finalAttrs.version "4.21") [
     # Patch `libxl` to search for `qemu-system-i386` properly.
