From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] xen: patch with XSA-500
Date: Tue, 28 Jul 2026 23:56:08 +0000
Message-ID: <546882.patch.3e9e11c4f102@nixpkgs.nixlore.dev>
In-Reply-To: <546882@nixpkgs.nixlore.dev>
References: <546882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546882/commits/3e9e11c4f10229f3edb56ec13188c790a7a6b8ca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

            Xen Security Advisory CVE-2026-62428 / XSA-500

               grant-table: type confusion in grant-copy

When grant-copy operations are processed, the respective grant may or may
not already be in use by another operation (a mapping or another copy).
For all copy operations the referenced guest frame is looked up.  When
another operation is already active for the grant (the grant is "pinned"),
what is being supplied back to actually carry out permission checks and
copy operation may not be consistent: The permission check may be carried
out on a page different from the one involved in the copy.

An unprivileged guest may be able to elevate its privileges to that of the
host.  Information leaks and Denial of Service (DoS) are possible as well.

https://xenbits.xen.org/xsa/advisory-500.html

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
(cherry picked from commit 38406cc3f62832734eaa4f0ef88c2641d5dea182)
---
 pkgs/by-name/xe/xen/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 439ad6ba0ded..d9a26e183c17 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -366,6 +366,12 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-UsAx2ouUB/BNpCQCObvcjj+DLPuRBqyxlI6QQsPXtWM=";
     })
 
+    # XSA #500
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa500.patch";
+      hash = "sha256-cQc/wkaP1wK7dzbdFHmvghK6BcokWrTAtxk0gtIDQ1E=";
+    })
+
     # patch `libxl` to search for `qemu-system-i386` properly. (Before 4.21)
     (fetchpatch {
       url = "https://github.com/xen-project/xen/commit/f6281291704aa356489f4bd927cc7348a920bd01.diff?full_index=1";
