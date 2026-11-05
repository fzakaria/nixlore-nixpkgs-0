From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xen: patch with XSA-523
Date: Thu, 05 Nov 2026 07:27:38 +0000
Message-ID: <583496.patch.02ac5499124b@nixpkgs.nixlore.dev>
In-Reply-To: <583496@nixpkgs.nixlore.dev>
References: <583496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583496/commits/02ac5499124b91ad0e41e6bb5cce5e9e5243b5aa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

   Xen Security Advisory CVE-2026-102703,CVE-2026-102704 / XSA-523

                    arbitrary read/write via grant copy

A common access pattern is a batch of Grant Copy operations acting on
adjacent address ranges in the same source or destination page.  For
performance reasons, Xen caches details internally to reuse already
validated data.  The conditions on when to re-validate the internal data
were not correct in some cases:

 - Frame numbers and grant references could wrongly be mixed up.  This
   is CVE-2026-102703.

 - Copying by frame number (rather than grant reference) is permitted
   only when operating on the caller's own memory.  The check to enforce
   this restriction was misplaced.  This is CVE-2026-102704.

A malicious guest can read and write arbitrary memory, belonging to
other domains, including Dom0.

https://xenbits.xenproject.org/xsa/advisory-523.html

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
(cherry picked from commit 9f88934d29d06253bb29af82b0529c5b0b94fa32)
---
 pkgs/by-name/xe/xen/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 157363041117..e78e74470c6c 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -243,6 +243,15 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://xenbits.xenproject.org/xsa/xsa520.patch";
       hash = "sha256-E2m+OOm7slNFV8t6Yhvbfn7FtBRE63GkCXMImQkDpnc=";
     })
+
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa523-1.patch";
+      hash = "sha256-/qCwbfdTPceZHReFDgLTuj5maaMk+N3gv/gADnv34ag=";
+    })
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa523-2.patch";
+      hash = "sha256-3b93RK4inVHFTVZjc5f1KSIbxpiPJah3MQ93wXSeVsM=";
+    })
   ]
   ++ optionals (versionOlder finalAttrs.version "4.21") [
     # Patch `libxl` to search for `qemu-system-i386` properly.
