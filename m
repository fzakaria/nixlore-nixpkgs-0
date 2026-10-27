From: "Samuel Dionne-Riel" <samuel.dionne-riel@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edk2: Add patch for GHSA-99cj-7hg9-mp4m
Date: Tue, 27 Oct 2026 23:07:54 +0000
Message-ID: <579841.patch.f22cb1b10919@nixpkgs.nixlore.dev>
In-Reply-To: <579841@nixpkgs.nixlore.dev>
References: <579841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579841/commits/f22cb1b10919a90978ca6014805af84fcb2a8560
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also known as CVE-2026-97631.

(cherry picked from commit b6863773ddd21f52f1e511017b21602f4d503b21)
---
 pkgs/by-name/ed/edk2/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
index 32d2848178e1..d90e559d03fc 100644
--- a/pkgs/by-name/ed/edk2/package.nix
+++ b/pkgs/by-name/ed/edk2/package.nix
@@ -55,6 +55,12 @@ stdenv.mkDerivation (finalAttrs: {
       })
 
       ./fix-cross-compilation-antlr-dlg.patch
+
+      (fetchpatch {
+        url = "https://github.com/tianocore/edk2/pull/13302.patch";
+        name = "GHSA-99cj-7hg9-mp4m_CVE-2026-97631.patch";
+        hash = "sha256-Hec2ei9mFOYXuleeoOYahv7ibbaTOD5LdW2V53lacQc=";
+      })
     ];
 
     postPatch = ''
