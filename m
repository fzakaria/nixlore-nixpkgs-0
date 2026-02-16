From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] busybox: backport tar hardlink security fix
Date: Mon, 16 Feb 2026 15:15:09 +0000
Message-ID: <491076.patch.8a3332cafb31@nixpkgs.nixlore.dev>
In-Reply-To: <491076@nixpkgs.nixlore.dev>
References: <491076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491076/commits/8a3332cafb31b9fe3d27efbcf45581f733a08aca
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: CVE-2026-26157
Fixes: CVE-2026-26158
Closes: https://github.com/NixOS/nixpkgs/issues/490697
Closes: https://github.com/NixOS/nixpkgs/issues/490699
(cherry picked from commit 3aa07b8f89138341cedacc7eb49e25ecfa11232a)
[backported additional patch so the security fix applies]
---
 pkgs/os-specific/linux/busybox/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
index e03cda2aad62..4353b331f587 100644
--- a/pkgs/os-specific/linux/busybox/default.nix
+++ b/pkgs/os-specific/linux/busybox/default.nix
@@ -115,6 +115,18 @@ stdenv.mkDerivation rec {
       url = "https://git.busybox.net/busybox/patch/?id=9a8796436b9b0641e13480811902ea2ac57881d3";
       hash = "sha256-pOARbCwiucrkNITBoOMpLF3GniYvJiyBeBi2/Aw2JY8=";
     })
+    # Addition of comments needed for next patch to apply.
+    (fetchpatch {
+      url = "https://git.busybox.net/busybox/patch/?id=029740a3e43835d2a71696449baba5250a346e0a";
+      hash = "sha256-HTN7swL74yrPw7XDJx0H8OMpV0thmzewc+uOUHTqd68=";
+    })
+    # tar: strip unsafe hardlink components - GNU tar does the same
+    (fetchpatch {
+      name = "CVE-2026-26157_CVE-2026-26158.patch";
+      url = "https://git.busybox.net/busybox/patch/?id=3fb6b31c716669e12f75a2accd31bb7685b1a1cb";
+      excludes = [ "networking/httpd_ratelimit_cgi.c" ]; # New since release.
+      hash = "sha256-Msm9sDZrVx7ofunnvnTS73SPKUUpR3Tv5xZ/wBd+rts=";
+    })
   ]
   ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) ./clang-cross.patch;
 
