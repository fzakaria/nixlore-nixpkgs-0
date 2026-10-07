From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] knot-resolver_6: pull upstream patches for 6.5.0 regressions
Date: Wed, 07 Oct 2026 06:52:09 +0000
Message-ID: <571196.patch.74cd864e846b@nixpkgs.nixlore.dev>
In-Reply-To: <571196@nixpkgs.nixlore.dev>
References: <571196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571196/commits/74cd864e846b1d4b2f13362efd82a3fb07a59b6d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ea99ba1a63ff90243a0dbb3a8d68ce34ed714b00)
---
 pkgs/by-name/kn/knot-resolver_6/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/kn/knot-resolver_6/package.nix b/pkgs/by-name/kn/knot-resolver_6/package.nix
index 9056c7930e29..a61bc23d5de0 100644
--- a/pkgs/by-name/kn/knot-resolver_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver_6/package.nix
@@ -52,6 +52,17 @@ let
     patches = [
       # Install-time paths sometimes differ from run-time paths in nixpkgs.
       ./paths.patch
+      # Temporary patches that will be included in further upstream releases.
+      (fetchpatch {
+        name = "logging-level-regression.patch";
+        url = "https://gitlab.nic.cz/knot/knot-resolver/-/commit/ec5b6d9f1a0defa5f817bf2d1c53a5df2f2a5e99.diff";
+        hash = "sha256-Bde8mIFUjf8aVBFh2TeWZMiw94VGMXkfd1+SvhzhvLo=";
+      })
+      (fetchpatch {
+        name = "musl-build-regression.patch";
+        url = "https://gitlab.nic.cz/knot/knot-resolver/-/commit/8c4bd515a0c0da5fbff85038322a2b9f2d077dfd.diff";
+        hash = "sha256-+fHQ2pmUGTLiCP+OKb5PobFfQ2nwdEGm+IXbSpK35Ik=";
+      })
     ];
 
     # systemd Exec* options are difficult to override in NixOS *if present*, so we drop them.
