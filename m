From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] xen: patch with XSA-504
Date: Tue, 28 Jul 2026 23:56:12 +0000
Message-ID: <546882.patch.cae50eebdfa1@nixpkgs.nixlore.dev>
In-Reply-To: <546882@nixpkgs.nixlore.dev>
References: <546882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546882/commits/cae50eebdfa1b64a41c5b350231ae4958631b89d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

            Xen Security Advisory CVE-2026-62431 / XSA-504

                   Viridian STIMER division by zero

The logic to handle periodic Viridian STIMERs performs a division with an
unchecked user-controller divisor value, that can be set to zero to cause a #DE
fault.

Enabling Viridian STIMERs to unprivileged HVM guests can result in a Denial
of Service (DoS) affecting the entire host.

https://xenbits.xen.org/xsa/advisory-504.html

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
(cherry picked from commit b5e8297324448dade81266ba48e5c6170e47f6df)
---
 pkgs/by-name/xe/xen/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 88e55d90b59b..39acdda24028 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -390,6 +390,12 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-l64K1LetmngV1V8Vy9fH4dEvUdlAH6ukXwuEMetg83A=";
     })
 
+    # XSA #504
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa504.patch";
+      hash = "sha256-uMygMaI824GW0L4obYXfaRIiohiBZpwAvoEO6slOZCE=";
+    })
+
     # patch `libxl` to search for `qemu-system-i386` properly. (Before 4.21)
     (fetchpatch {
       url = "https://github.com/xen-project/xen/commit/f6281291704aa356489f4bd927cc7348a920bd01.diff?full_index=1";
