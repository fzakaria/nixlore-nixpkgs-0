From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] calibre: apply fix for CVE-2026-33206
Date: Thu, 02 Apr 2026 07:54:12 +0000
Message-ID: <505938.patch.2a0683fe6933@nixpkgs.nixlore.dev>
In-Reply-To: <505938@nixpkgs.nixlore.dev>
References: <505938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505938/commits/2a0683fe6933aa15a7ba20c95a208dd45102cd1b
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE: https://nvd.nist.gov/vuln/detail/CVE-2026-33206
Upstream advisory: GHSA-h3p4-m74f-43g6
Nix security tracking issue: https://tracker.security.nixos.org/issues/NIXPKGS-2026-0825

Fixes #504458

Not-cherry-picked-because: unstable version bump not suitable for backport
---
 pkgs/by-name/ca/calibre/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 5e5d6aa14f29..1ac8f7e9a560 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -153,6 +153,15 @@ stdenv.mkDerivation (finalAttrs: {
         url = "https://github.com/kovidgoyal/calibre/commit/b1ef6a8142b8dadeb7e72c250c65d42b36ee7118.patch";
         hash = "sha256-1uZ2c+yUilt06okc0vSgilPrmvluAodbwEMEtdd/7JE=";
       })
+      # Fix CVE-2026-33206
+      # http://tracker.security.nixos.org/issues/NIXPKGS-2026-0825
+      # https://github.com/NixOS/nixpkgs/issues/504458
+      # Fixed upstream in 9.6.0.
+      (fetchpatch {
+        name = "CVE-2026-33206.patch";
+        url = "https://github.com/kovidgoyal/calibre/commit/c43f347837dbc00d9a7b5ff15a228b6f6081e290.patch";
+        hash = "sha256-rHDMaZ/P9Or6Asr9YZO1lmvNqEpoFfil1w98t713XdI=";
+      })
     ]
     ++ lib.optional (!unrarSupport) ./dont_build_unrar_plugin.patch;
 
