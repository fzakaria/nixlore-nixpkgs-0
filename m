From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] calibre: apply fix for CVE-2026-27824
Date: Wed, 04 Mar 2026 06:56:22 +0000
Message-ID: <496499.patch.59903d8cf6a9@nixpkgs.nixlore.dev>
In-Reply-To: <496499@nixpkgs.nixlore.dev>
References: <496499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496499/commits/59903d8cf6a9bce586a1dc6cd2eb1eb4ff1979cf
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE: https://nvd.nist.gov/vuln/detail/CVE-2026-27824
Upstream advisory: GHSA-vhxc-r7v8-2xrw
Nix security tracking issue: https://tracker.security.nixos.org/issues/NIXPKGS-2026-0504

Fixes #496127

Not-cherry-picked-because: unstable version bump not suitable for backport
---
 pkgs/by-name/ca/calibre/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index a0accbba8a50..5b90daa46b78 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -121,6 +121,15 @@ stdenv.mkDerivation (finalAttrs: {
         url = "https://github.com/kovidgoyal/calibre/commit/a468ce0f268032eea1f7431853248148ffa2e06a.patch";
         hash = "sha256-98htxrV0Wc2UmZOgEjoj6JDWmUbvS0GoC7svUhv4+ns=";
       })
+      # Fix CVE-2026-27824
+      # http://tracker.security.nixos.org/issues/NIXPKGS-2026-0504
+      # https://github.com/NixOS/nixpkgs/issues/496127
+      # Fixed upstream in 9.4.0.
+      (fetchpatch {
+        name = "CVE-2026-27824.patch";
+        url = "https://github.com/kovidgoyal/calibre/commit/2f273444460d06f72f7a8f390f5f9ff325d1f836.patch";
+        hash = "sha256-xKkt8v/HFB3swY6dKlMrycPt5NCFN4FRH3iRO/1aokQ=";
+      })
     ]
     ++ lib.optional (!unrarSupport) ./dont_build_unrar_plugin.patch;
 
