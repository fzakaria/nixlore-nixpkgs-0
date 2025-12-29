From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] inkscape: Improve shell
Date: Mon, 29 Dec 2025 09:11:37 +0000
Message-ID: <474995.patch.c47e0f21c52b@nixpkgs.nixlore.dev>
In-Reply-To: <474995@nixpkgs.nixlore.dev>
References: <474995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474995/commits/c47e0f21c52bf9eb75904f19badb1e8584571078
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables better keyboard interaction, including a command history for `inkscape --shell`.

Introduced in Inkscape 1.1 but missed during update:
https://gitlab.com/inkscape/inkscape/-/merge_requests/1495
---
 pkgs/applications/graphics/inkscape/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index d03f7d3bcf36..f8c18f091a2d 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -35,6 +35,7 @@
   libXft,
   libxml2,
   libxslt,
+  readline,
   ninja,
   perlPackages,
   pkg-config,
@@ -162,6 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXft
     libxml2
     libxslt
+    readline
     perlPackages.perl
     poppler
     popt
