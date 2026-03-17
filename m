From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: apply fix for CVE-2026-30853
Date: Tue, 17 Mar 2026 12:37:07 +0000
Message-ID: <500715.patch.90e9fb25ca05@nixpkgs.nixlore.dev>
In-Reply-To: <500715@nixpkgs.nixlore.dev>
References: <500715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500715/commits/90e9fb25ca0587115b8cbea95dcd78accec4a786
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE: https://nvd.nist.gov/vuln/detail/CVE-2026-20853
Upstream advisory: GHSA-7mp7-rfrg-542x
Nix security tracking issue: https://tracker.security.nixos.org/issues/NIXPKGS-2026-0656

Fixes #500148

Not-cherry-picked-because: unstable version bump not suitable for backport
---
 pkgs/by-name/ca/calibre/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 5b90daa46b78..5ca60f3f7852 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -130,6 +130,15 @@ stdenv.mkDerivation (finalAttrs: {
         url = "https://github.com/kovidgoyal/calibre/commit/2f273444460d06f72f7a8f390f5f9ff325d1f836.patch";
         hash = "sha256-xKkt8v/HFB3swY6dKlMrycPt5NCFN4FRH3iRO/1aokQ=";
       })
+      # Fix CVE-2026-30853
+      # http://tracker.security.nixos.org/issues/NIXPKGS-2026-0656
+      # https://github.com/NixOS/nixpkgs/issues/500148
+      # Fixed upstream in 9.5.0.
+      (fetchpatch {
+        name = "CVE-2026-30853.patch";
+        url = "https://github.com/kovidgoyal/calibre/commit/0f8dc639337d9ace67201e15ca12d5906d05f4c8.patch";
+        hash = "sha256-P/x1dsxHQ1cp/H34CIXvBvge2LCEQ1QKrTuJwpOEunY=";
+      })
     ]
     ++ lib.optional (!unrarSupport) ./dont_build_unrar_plugin.patch;
 
