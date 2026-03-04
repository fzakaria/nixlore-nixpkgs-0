From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] calibre: apply fix for CVE-2026-26064
Date: Wed, 04 Mar 2026 06:56:19 +0000
Message-ID: <496499.patch.eda05a61c2a8@nixpkgs.nixlore.dev>
In-Reply-To: <496499@nixpkgs.nixlore.dev>
References: <496499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496499/commits/eda05a61c2a82bd138660ea69034eba41eca87e9
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE: https://nvd.nist.gov/vuln/detail/CVE-2026-26064
Upstream advisory: GHSA-72ch-3hqc-pgmp
Nix security tracking issue: https://tracker.security.nixos.org/issues/NIXPKGS-2026-0326

Fixes #494339

Not-cherry-picked-because: unstable version bump not suitable for backport
---
 pkgs/by-name/ca/calibre/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index edc46407af8c..9dc79d1e4c7b 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -94,6 +94,15 @@ stdenv.mkDerivation (finalAttrs: {
       # Manually ported to the current release version from the patch:
       # https://github.com/kovidgoyal/calibre/commit/f0649b27512e987b95fcab2e1e0a3bcdafc23379.patch
       ./CVE-2026-25731.patch
+      # Fix CVE-2026-26064
+      # http://tracker.security.nixos.org/issues/NIXPKGS-2026-0326
+      # https://github.com/NixOS/nixpkgs/issues/494339
+      # Fixed upstream in 9.3.0.
+      (fetchpatch {
+        name = "CVE-2026-26064.patch";
+        url = "https://github.com/kovidgoyal/calibre/commit/e1b5f9b45a5e8fa96c136963ad9a1d35e6adac62.patch";
+        hash = "sha256-C7DBSuaL5VpLbjh/jMar+QdoqaobKcpEWJIIbpxMwjE=";
+      })
     ]
     ++ lib.optional (!unrarSupport) ./dont_build_unrar_plugin.patch;
 
