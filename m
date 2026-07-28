From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] xen: patch with XSA-507
Date: Tue, 28 Jul 2026 23:56:15 +0000
Message-ID: <546882.patch.781f8f74026b@nixpkgs.nixlore.dev>
In-Reply-To: <546882@nixpkgs.nixlore.dev>
References: <546882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546882/commits/781f8f74026b19473ea0486d544ddfd12635f719
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

            Xen Security Advisory CVE-2026-62434 / XSA-507

                PoD: Don't try to reclaim special pages

A guest started with Populated on Demand enabled (PoD) can attempt to
reclaim pages which aren't regular guest RAM.  This can cause corruption
of memory management state in Xen.

A buggy or malicious guest can cause corruption of Xen's state, leading
to crashes or other malfunctions.  Information leak and privilege
escalation cannot be ruled out.

https://xenbits.xen.org/xsa/advisory-507.html

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
(cherry picked from commit 75cf4c4338525ab07351b4852968e89d53c54744)
---
 pkgs/by-name/xe/xen/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 8bd33a7a283e..f7111fa0ecb7 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -408,6 +408,12 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-8unTCZE3Kh2JfqDSG5KrgRx9zL9J9pcVzeXnO5vUM0Y=";
     })
 
+    # XSA #507
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa507.patch";
+      hash = "sha256-3d5h0evLsFzTAyEDYstvPFcqYLirIZxMWPSY5L868ng=";
+    })
+
     # patch `libxl` to search for `qemu-system-i386` properly. (Before 4.21)
     (fetchpatch {
       url = "https://github.com/xen-project/xen/commit/f6281291704aa356489f4bd927cc7348a920bd01.diff?full_index=1";
