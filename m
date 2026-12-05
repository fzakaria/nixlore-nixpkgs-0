From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xen: patch with XSA-543
Date: Sat, 05 Dec 2026 11:09:42 +0000
Message-ID: <597889.patch.c171152f9625@nixpkgs.nixlore.dev>
In-Reply-To: <597889@nixpkgs.nixlore.dev>
References: <597889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597889/commits/c171152f96257e6680d0c7b04791f2e3131c8042
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4983a117bacb85c12c4ed8be040643f8759a14a5)

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index bf27ac45001e..193b592b30e6 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -190,6 +190,10 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://xenbits.xenproject.org/xsa/xsa542-4.22.patch";
       hash = "sha256-Qmwer2CHMlKe1SSFiyC48dpgBlhM0ViFkfWgtNITX5g=";
     })
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa543.patch";
+      hash = "sha256-MGnp48C+0sST7+QLBKmo7rNZBIKdzvYJdejStVtZGTc=";
+    })
   ]
   ++ optionals (versionOlder finalAttrs.version "4.21") [
     # Patch `libxl` to search for `qemu-system-i386` properly.
