From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostcript: apply patches for CVE-2025-59798, CVE-2025-59799 and CVE-2025-59800
Date: Tue, 21 Oct 2025 18:33:49 +0000
Message-ID: <454289.patch.d7dabd8348a3@nixpkgs.nixlore.dev>
In-Reply-To: <454289@nixpkgs.nixlore.dev>
References: <454289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454289/commits/d7dabd8348a3c94302d7a7bec08b0c688c49d3d7
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting the security fixes of #441694
The code related to CVE-2025-59801 is not present in the source tarball we
buidl ghostscript from.

Not-cherry-picked-because: Ghostscript 10.06.0 has breaking changes
---
 pkgs/by-name/gh/ghostscript/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/gh/ghostscript/package.nix b/pkgs/by-name/gh/ghostscript/package.nix
index 9fac60a8c5f7..aaf56591f6f6 100644
--- a/pkgs/by-name/gh/ghostscript/package.nix
+++ b/pkgs/by-name/gh/ghostscript/package.nix
@@ -82,6 +82,21 @@ stdenv.mkDerivation rec {
       url = "https://salsa.debian.org/debian/ghostscript/-/raw/01e895fea033cc35054d1b68010de9818fa4a8fc/debian/patches/2010_add_build_timestamp_setting.patch";
       hash = "sha256-XTKkFKzMR2QpcS1YqoxzJnyuGk/l/Y2jdevsmbMtCXA=";
     })
+    (fetchpatch2 {
+      name = "CVE-2025-59798.patch";
+      url = "https://github.com/ArtifexSoftware/ghostpdl/commit/0cae41b23a9669e801211dd4cf97b6dadd6dbdd7.patch?full_index=1";
+      hash = "sha256-M530YPAhD1vbGuaK5Dg/CFt9Rxi7fIA/qK3Yrirr8G0=";
+    })
+    (fetchpatch2 {
+      name = "CVE-2025-59799.patch";
+      url = "https://github.com/ArtifexSoftware/ghostpdl/commit/6dab38fb211f15226c242ab7a83fa53e4b0ff781.patch?full_index=1";
+      hash = "sha256-Uuw0Kw5GoZgX0AnrUUpvxEGXQ2cSOfgbtNY6e8nNAWw=";
+    })
+    (fetchpatch2 {
+      name = "CVE-2025-59800.patch";
+      url = "https://github.com/ArtifexSoftware/ghostpdl/commit/176cf0188a2294bc307b8caec876f39412e58350.patch?full_index=1";
+      hash = "sha256-DaMsTzXlRc+8HVuYsrAW8X44G9r0csW1WLro/5NIq0U=";
+    })
   ];
 
   outputs = [
