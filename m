From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] inkscape: Improve shell
Date: Wed, 04 Feb 2026 07:29:09 +0000
Message-ID: <486839.patch.5d3985889bbc@nixpkgs.nixlore.dev>
In-Reply-To: <486839@nixpkgs.nixlore.dev>
References: <486839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486839/commits/5d3985889bbc201b0c153d54000aec6096570e20
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables better keyboard interaction, including a command history for `inkscape --shell`.

Introduced in Inkscape 1.1 but missed during update:
https://gitlab.com/inkscape/inkscape/-/merge_requests/1495

(cherry picked from commit c47e0f21c52bf9eb75904f19badb1e8584571078)
---
 pkgs/applications/graphics/inkscape/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index 8fd685dd7ce1..c7447c25c389 100644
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
@@ -182,6 +183,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXft
     libxml2
     libxslt
+    readline
     perlPackages.perl
     poppler
     popt
