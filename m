From: "Edoardo Signorini" <mail@edoars.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sage: fix build with cython 3.3
Date: Mon, 19 Oct 2026 11:36:35 +0000
Message-ID: <575965.patch.03b984726c29@nixpkgs.nixlore.dev>
In-Reply-To: <575965@nixpkgs.nixlore.dev>
References: <575965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575965/commits/03b984726c295e86853f692bbac8fecf495f8ac5
X-GitHub-Login: edoars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sage/sage-src.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
index a5d68c8e7974..36e7bf35da5f 100644
--- a/pkgs/by-name/sa/sage/sage-src.nix
+++ b/pkgs/by-name/sa/sage/sage-src.nix
@@ -167,6 +167,15 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-msXUEbeO2rbP5m+EV8WmX6i8oQIfRLWEDGbIdz//lek=";
     })
 
+    # https://github.com/sagemath/sage/pull/42742, landed in 10.10.rc0
+    (fetchpatch2 {
+      name = "cython-3.3-update.patch";
+      url = "https://github.com/sagemath/sage/commit/0c6f9825c5347cd8b455928950a1336fe7f630f2.patch?full_index=1";
+      # only reverts a cython version constraint that 10.9 does not have
+      excludes = [ "pyproject.toml" ];
+      hash = "sha256-br8WpGWNsYTrZ1lSkaKqnDNusBQ1SDCStBNSiXrptME=";
+    })
+
     # work around https://github.com/ipython/ipython/issues/15207, which
     # will likely be properly fixed in IPython 9.16.
     ./patches/ipython-9_15-workaround.patch
