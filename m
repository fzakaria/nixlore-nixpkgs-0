From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] serd: fix updateScript
Date: Tue, 10 Nov 2026 05:35:16 +0000
Message-ID: <585926.patch.cd26640e6c9b@nixpkgs.nixlore.dev>
In-Reply-To: <585926@nixpkgs.nixlore.dev>
References: <585926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585926/commits/cd26640e6c9bd95b391c221e6ccc54dfdc3c505d
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/se/serd/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/serd/package.nix b/pkgs/by-name/se/serd/package.nix
index daebebf15e70..0f031a09fc08 100644
--- a/pkgs/by-name/se/serd/package.nix
+++ b/pkgs/by-name/se/serd/package.nix
@@ -51,10 +51,10 @@ stdenv.mkDerivation (finalAttrs: {
 
       set -eu -o pipefail
 
-      # Expect the text in format of 'download.drobilla.net/serd-0.30.16.tar.xz">'
-      new_version="$(curl -s https://drobilla.net/category/serd/ |
-          pcre2grep -o1 'download.drobilla.net/serd-([0-9.]+).tar.xz' |
-          head -n1)"
+      # Expect links in format of 'serd-0.30.16.tar.xz"' in the download directory
+      new_version="$(curl -s https://download.drobilla.net/ |
+          pcre2grep -o1 'serd-([0-9.]+)\.tar\.xz' |
+          sort -V | tail -n1)"
       update-source-version ${finalAttrs.pname} "$new_version"
     '';
   };
