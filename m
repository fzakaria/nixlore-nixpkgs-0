From: "Dave Walker" <dave@daviey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kexec-tools: fix build with LLVM linker
Date: Sat, 11 Oct 2025 15:08:16 +0000
Message-ID: <451026.patch.4e7a3a020d5d@nixpkgs.nixlore.dev>
In-Reply-To: <451026@nixpkgs.nixlore.dev>
References: <451026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451026/commits/4e7a3a020d5d7783bf2dcc91cd005876a8369ae6
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport upstream fix (efb97b509b1a) for kexec_test failing to link
with newer ld.lld versions. The linker now errors when section
addresses are below the default image base of 0x400000.

The upstream solution uses a linker script that explicitly sets the
image base to 0x10000 and properly orders sections to avoid overlaps
with .note.gnu.property.

This fix will be included in the upcoming 2.0.32 release.

Fixes #450670
---
 pkgs/by-name/ke/kexec-tools/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ke/kexec-tools/package.nix b/pkgs/by-name/ke/kexec-tools/package.nix
index d4afe126caa4..b23325dab83f 100644
--- a/pkgs/by-name/ke/kexec-tools/package.nix
+++ b/pkgs/by-name/ke/kexec-tools/package.nix
@@ -28,6 +28,11 @@ stdenv.mkDerivation rec {
       url = "https://git.kernel.org/pub/scm/utils/kernel/kexec/kexec-tools.git/patch/?id=daa29443819d3045338792b5ba950ed90e79d7a5";
       hash = "sha256-Nq5HIcLY6KSvvrs2sbfE/vovMbleJYElHW9AVRU5rSA=";
     })
+    # Fix kexec_test linking with LLVM linker (will be in 2.0.32)
+    (fetchpatch {
+      url = "https://git.kernel.org/pub/scm/utils/kernel/kexec/kexec-tools.git/patch/?id=efb97b509b1a43fce8fe150135cf8167aa0db440";
+      hash = "sha256-NiiiJM6+knsfrMqzcfqbedIBK+apBjDCZwIb4tSj0ho=";
+    })
   ]
   ++ lib.optionals (stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isAbiElfv2) [
     # Use ELFv2 ABI on ppc64be
