From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] xen: patch with XSA-518
Date: Sun, 18 Oct 2026 22:32:49 +0000
Message-ID: <575769.patch.f8733e9d1b31@nixpkgs.nixlore.dev>
In-Reply-To: <575769@nixpkgs.nixlore.dev>
References: <575769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575769/commits/f8733e9d1b31e588655138f11b19bdcbcc766ee9
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

            Xen Security Advisory CVE-2026-79611 / XSA-518

      VMX: VMentry failure with branch tracing and blocked states

For XSA-308 logic was introduced, as VMX VMEntry checks do not like the
exact combination of state which occurs when #DB in intercepted, Single
Stepping is active, and blocked by STI/MovSS is active, despite this being
a legitimate state to be in.  The resulting VMEntry failure is fatal to
the guest.

Sadly there is another special sub-case of the above, with branch tracing
enabled.  In that case the prior adjustment would still cause a VMentry
failure, as before fatal to the guest.

HVM/PVH guest userspace code may be able to crash the guest, resulting
in a guest Denial of Service.

https://xenbits.xenproject.org/xsa/advisory-518.html

Not-cherry-picked-because: NixOS 26.05 ships with Xen 4.20, which requires the special xsa518-4.20.patch file. This is in contrast with unstable, which ships with Xen 4.22 and thus can use the regular patch.
Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index edbb16cb33c0..c1a25b83e703 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -224,6 +224,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://xenbits.xenproject.org/xsa/xsa517.patch";
       hash = "sha256-3IyzQwK3+rM0BulhaAUBQCceLp/AuiXZSKMHaCkeMy8=";
     })
+
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa518-4.20.patch";
+      hash = "sha256-8rWeuMwn7Nk7Q8yXCRNIp5CJCS/e5kZBpKQkkz6ETwM=";
+    })
   ]
   ++ optionals (versionOlder finalAttrs.version "4.21") [
     # Patch `libxl` to search for `qemu-system-i386` properly.
