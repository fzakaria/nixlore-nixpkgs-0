From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcss: fix CVE-2026-116740
Date: Mon, 02 Nov 2026 20:51:20 +0000
Message-ID: <582411.patch.83350f457693@nixpkgs.nixlore.dev>
In-Reply-To: <582411@nixpkgs.nixlore.dev>
References: <582411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582411/commits/83350f457693584dc1625c7f7b3b5eec02c33643
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcss/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libcss/package.nix b/pkgs/by-name/li/libcss/package.nix
index 9e749639bcfb..d0d54d55d0c1 100644
--- a/pkgs/by-name/li/libcss/package.nix
+++ b/pkgs/by-name/li/libcss/package.nix
@@ -20,6 +20,14 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
+    # CVE-2026-116740: NULL pointer dereference in media query parser
+    # remove on next release
+    (fetchpatch {
+      name = "fix-null-pointer-dereference.patch";
+      url = "https://github.com/netsurf-browser/libcss/commit/006ffc4096040da13690abc380e5f828ec08284d.patch";
+      hash = "sha256-/e2lPBwATfgHx59CsT29XcDLGVPUGX/jalpbKquNnME=";
+    })
+
     # select: computed: Squash -Wcalloc-transposed-args (gcc-14)
     # remove on next release
     ./fix-calloc-transposed-args-computed.patch
