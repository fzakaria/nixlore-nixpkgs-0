From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnumeric: patch CVE-2026-97222
Date: Mon, 05 Oct 2026 16:18:32 +0000
Message-ID: <570563.patch.f3b434bd8ed4@nixpkgs.nixlore.dev>
In-Reply-To: <570563@nixpkgs.nixlore.dev>
References: <570563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570563/commits/f3b434bd8ed480ffc2175fb78395d85f6becc5bd
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #567120

(cherry picked from commit f24f9b86a2780c87be28108e25c8310a642f2c8d)
---
 pkgs/by-name/gn/gnumeric/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gn/gnumeric/package.nix b/pkgs/by-name/gn/gnumeric/package.nix
index c970c80a1bf2..0c7d71ebc13f 100644
--- a/pkgs/by-name/gn/gnumeric/package.nix
+++ b/pkgs/by-name/gn/gnumeric/package.nix
@@ -44,6 +44,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://gitlab.gnome.org/GNOME/gnumeric/-/commit/dee6523426b75c10c36b188fafe6e7a27b6631e3.patch";
       hash = "sha256-a4KgxsrU9m/dZqu2LNC+jWiXvCTcRPzZW/67pg8yLGY=";
     })
+    (fetchpatch {
+      name = "CVE-2026-97222.patch";
+      url = "https://gitlab.gnome.org/GNOME/gnumeric/-/commit/bc1dee29525933994181fb2307d6ad584de6040d.diff";
+      hash = "sha256-8A56BLNgekDOYZnA6WqQiyoC0iJTPJQ8jEPnoKv0OPM=";
+    })
   ];
 
   postPatch = ''
