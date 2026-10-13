From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] xen: patch with XSA-519
Date: Tue, 13 Oct 2026 12:48:05 +0000
Message-ID: <573586.patch.49099212df7a@nixpkgs.nixlore.dev>
In-Reply-To: <573586@nixpkgs.nixlore.dev>
References: <573586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573586/commits/49099212df7ad04b8234c1c610df8f2cfcee5114
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

   Xen Security Advisory CVE-2026-102699,CVE-2026-102702 / XSA-519

            Arm: multiple issues with GNTTABOP_cache_flush

1) XSA-437 (CVE-2023-34321) addressed issues with overflows in
   calculations involved in guests flushing caches through
   GNTTABOP_cache_flush.  Unfortunately the fix there introduced a
   calculation which may underflow, resulting in a loop which would - at
   least on 64-bit Arm - take excessively long, and which would likely
   eventually crash the hypervisor.

   This is CVE-2026-102699.

2) GNTTABOP_cache_flush may be issued on memory mapped from another
   domain using the grant table interface.  However there was no
   restriction to disallow the use of invalidate-without-clean against
   read-only grant mappings, which may corrupt the granted memory.

   This is CVE-2026-102702.

A malicious unprivileged guest may crash the hypervisor, causing a
Denial of Service (DoS) affecting the entire host, or corrupt memory
belonging to another domain.  Privilege escalation and information leaks
cannot be ruled out.

https://xenbits.xenproject.org/xsa/advisory-519.html

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 7077adb1dba1..708943fc9a27 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -250,6 +250,15 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://xenbits.xenproject.org/xsa/xsa518.patch";
       hash = "sha256-/JGtNoreyCo7SNDVxCB9RuvpZLbWzJj8djcKp2jsEqE=";
     })
+
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa519-1.patch";
+      hash = "sha256-vQAUDNcfSm4fKqdNGnfJzURSEji33lWAFXmZ4Q8ByMc=";
+    })
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa519-2.patch";
+      hash = "sha256-dycKGN8YptATwc2bF/q+GOx3pGm/GXIv5On0BJnUgDc=";
+    })
   ]
   ++ optionals (versionOlder finalAttrs.version "4.21") [
     # Patch `libxl` to search for `qemu-system-i386` properly.
