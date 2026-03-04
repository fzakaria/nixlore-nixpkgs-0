From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] calibre: apply fix for CVE-2026-26065
Date: Wed, 04 Mar 2026 06:56:20 +0000
Message-ID: <496499.patch.75c7832a7dfc@nixpkgs.nixlore.dev>
In-Reply-To: <496499@nixpkgs.nixlore.dev>
References: <496499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496499/commits/75c7832a7dfc70dc0256fe08f8fd58ba18a2cb79
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE: https://nvd.nist.gov/vuln/detail/CVE-2026-26065
Upstream advisory: GHSA-vmfh-7mr7-pp2w
Nix security tracking issue: https://tracker.security.nixos.org/issues/NIXPKGS-2026-0327

Fixes #494340

Not-cherry-picked-because: unstable version bump not suitable for backport
---
 pkgs/by-name/ca/calibre/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 9dc79d1e4c7b..3925a0946d68 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -103,6 +103,15 @@ stdenv.mkDerivation (finalAttrs: {
         url = "https://github.com/kovidgoyal/calibre/commit/e1b5f9b45a5e8fa96c136963ad9a1d35e6adac62.patch";
         hash = "sha256-C7DBSuaL5VpLbjh/jMar+QdoqaobKcpEWJIIbpxMwjE=";
       })
+      # Fix CVE-2026-26065
+      # http://tracker.security.nixos.org/issues/NIXPKGS-2026-0327
+      # https://github.com/NixOS/nixpkgs/issues/494340
+      # Fixed upstream in 9.3.0.
+      (fetchpatch {
+        name = "CVE-2026-26065.patch";
+        url = "https://github.com/kovidgoyal/calibre/commit/b6da1c3878c06eb1356cb0ec1106cb66e0e9bfb8.patch";
+        hash = "sha256-zYC2A5qNsCWycygnD+SjtgSE5kclWXIe/etfZAL3Mek=";
+      })
     ]
     ++ lib.optional (!unrarSupport) ./dont_build_unrar_plugin.patch;
 
