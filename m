From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] xen: patch with XSA-508
Date: Tue, 28 Jul 2026 12:36:56 +0000
Message-ID: <546656.patch.1489c9a1d537@nixpkgs.nixlore.dev>
In-Reply-To: <546656@nixpkgs.nixlore.dev>
References: <546656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546656/commits/1489c9a1d5370a0d7fe4d204e44e40c2a8c5c304
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

                    Xen Security Advisory XSA-508

            pygrub is only supported in de-privileged mode

XSA-443 and XSA-497 addressed specific issues in specific file system
drivers (libfsimage) used by pygrub.  Further issues were reported, and
yet more are to be expected. XSA-443 introduced a means to run pygrub
de-privileged.  Only this mode of operation is security supported from
now on.

A guest using pygrub can escalate its privilege to that of the domain
construction tools (i.e., normally, to control of the host).

https://xenbits.xen.org/xsa/advisory-508.html

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index f7111fa0ecb7..8fe896762437 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -414,6 +414,12 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-3d5h0evLsFzTAyEDYstvPFcqYLirIZxMWPSY5L868ng=";
     })
 
+    # XSA #508
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa508.patch";
+      hash = "sha256-KhNGfEsVxlxFbnlO+yeeIj8Eo75NE9QOPmg0xlt8U6U=";
+    })
+
     # patch `libxl` to search for `qemu-system-i386` properly. (Before 4.21)
     (fetchpatch {
       url = "https://github.com/xen-project/xen/commit/f6281291704aa356489f4bd927cc7348a920bd01.diff?full_index=1";
