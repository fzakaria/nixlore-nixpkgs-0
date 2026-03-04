From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] calibre: apply fix for CVE-2026-27810
Date: Wed, 04 Mar 2026 06:56:21 +0000
Message-ID: <496499.patch.a96c6c9a273e@nixpkgs.nixlore.dev>
In-Reply-To: <496499@nixpkgs.nixlore.dev>
References: <496499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496499/commits/a96c6c9a273e9e819cf8373a215c7522ee70d5a7
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE: https://nvd.nist.gov/vuln/detail/CVE-2026-27810
Upstream advisory: GHSA-5fpj-fxw7-8grw
Nix security tracking issue: https://tracker.security.nixos.org/issues/NIXPKGS-2026-0485

Fixes #495148

Not-cherry-picked-because: unstable version bump not suitable for backport
---
 pkgs/by-name/ca/calibre/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 3925a0946d68..a0accbba8a50 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -112,6 +112,15 @@ stdenv.mkDerivation (finalAttrs: {
         url = "https://github.com/kovidgoyal/calibre/commit/b6da1c3878c06eb1356cb0ec1106cb66e0e9bfb8.patch";
         hash = "sha256-zYC2A5qNsCWycygnD+SjtgSE5kclWXIe/etfZAL3Mek=";
       })
+      # Fix CVE-2026-27810
+      # http://tracker.security.nixos.org/issues/NIXPKGS-2026-0485
+      # https://github.com/NixOS/nixpkgs/issues/495148
+      # Fixed upstream in 9.4.0.
+      (fetchpatch {
+        name = "CVE-2026-27810.patch";
+        url = "https://github.com/kovidgoyal/calibre/commit/a468ce0f268032eea1f7431853248148ffa2e06a.patch";
+        hash = "sha256-98htxrV0Wc2UmZOgEjoj6JDWmUbvS0GoC7svUhv4+ns=";
+      })
     ]
     ++ lib.optional (!unrarSupport) ./dont_build_unrar_plugin.patch;
 
