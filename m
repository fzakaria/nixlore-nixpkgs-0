From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] calibre: apply fix for CVE-2026-33205
Date: Thu, 02 Apr 2026 07:54:11 +0000
Message-ID: <505938.patch.9d0fbb255096@nixpkgs.nixlore.dev>
In-Reply-To: <505938@nixpkgs.nixlore.dev>
References: <505938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505938/commits/9d0fbb25509640e3822bed383d349afcbbf8c061
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE: https://nvd.nist.gov/vuln/detail/CVE-2026-33205
Upstream advisory: GHSA-4926-v9px-wv7v
Nix security tracking issue: https://tracker.security.nixos.org/issues/NIXPKGS-2026-0824

Fixes #504457

Not-cherry-picked-because: unstable version bump not suitable for backport
---
 pkgs/by-name/ca/calibre/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index e85a68bbd987..5e5d6aa14f29 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -139,6 +139,20 @@ stdenv.mkDerivation (finalAttrs: {
         url = "https://github.com/kovidgoyal/calibre/commit/0f8dc639337d9ace67201e15ca12d5906d05f4c8.patch";
         hash = "sha256-P/x1dsxHQ1cp/H34CIXvBvge2LCEQ1QKrTuJwpOEunY=";
       })
+      # Fix CVE-2026-33205
+      # http://tracker.security.nixos.org/issues/NIXPKGS-2026-0824
+      # https://github.com/NixOS/nixpkgs/issues/504457
+      # Fixed upstream in 9.6.0.
+      (fetchpatch {
+        name = "CVE-2026-33205.1.patch";
+        url = "https://github.com/kovidgoyal/calibre/commit/6eb7b5458f183c8a037e9d7dac428122a77204e4.patch";
+        hash = "sha256-JhMTuvqR0CZ1zNYC3pKRnu07ftl71Z/IDS3sKa3i2Ic=";
+      })
+      (fetchpatch {
+        name = "CVE-2026-33205.2.patch";
+        url = "https://github.com/kovidgoyal/calibre/commit/b1ef6a8142b8dadeb7e72c250c65d42b36ee7118.patch";
+        hash = "sha256-1uZ2c+yUilt06okc0vSgilPrmvluAodbwEMEtdd/7JE=";
+      })
     ]
     ++ lib.optional (!unrarSupport) ./dont_build_unrar_plugin.patch;
 
