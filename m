From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] xen: patch with XSA-503
Date: Tue, 28 Jul 2026 23:56:11 +0000
Message-ID: <546882.patch.30e51b880e05@nixpkgs.nixlore.dev>
In-Reply-To: <546882@nixpkgs.nixlore.dev>
References: <546882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546882/commits/30e51b880e052e78c0260bd2f127d8451924cd88
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

            Xen Security Advisory CVE-2026-62430 / XSA-503

               x86: Out-of-bounds read in vRTC emulation

Accesses to the CMOS memory contents are done using an indirect IO port
pair.  Therefore Xen needs to cache the guest chosen index, and one of
the usages of the index didn't take the necessary locking to avoid
concurrent changes.  As a result, a guest could change the index after
it being checked, causing a subsequent out-of-bound read access to the
contents of an array.

An attacker can read out-of-bounds, this is limited to Xen data, and not
data belonging to other guests.

https://xenbits.xen.org/xsa/advisory-503.html

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
(cherry picked from commit 3001f48acc070f9460f392796a134ccc37dbd29a)
---
 pkgs/by-name/xe/xen/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 2e2f12ab2b8c..88e55d90b59b 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -384,6 +384,12 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-hSmNtFwYValGoTwYgoz0uXhQiQV/pZ4rsYRNLAY5Ak8=";
     })
 
+    # XSA #503
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa503.patch";
+      hash = "sha256-l64K1LetmngV1V8Vy9fH4dEvUdlAH6ukXwuEMetg83A=";
+    })
+
     # patch `libxl` to search for `qemu-system-i386` properly. (Before 4.21)
     (fetchpatch {
       url = "https://github.com/xen-project/xen/commit/f6281291704aa356489f4bd927cc7348a920bd01.diff?full_index=1";
