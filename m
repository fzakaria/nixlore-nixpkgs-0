From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] redo-apenwarr: Fix failure with bash-5.3
Date: Wed, 30 Jul 2025 23:09:03 +0000
Message-ID: <429699.patch.24491685b48f@nixpkgs.nixlore.dev>
In-Reply-To: <429699@nixpkgs.nixlore.dev>
References: <429699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429699/commits/24491685b48f8b07a214839b10c232dc903c283c
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure manifests as:

    minimal/do: line 358: cd: null directory

In bash 5.3, command "cd ''" fails, while in the previous bash version
it succeeds and no directory is changed. In the fix, we replace empty
"$dodir" with ".".

Context:
- https://github.com/apenwarr/redo/pull/47
- https://cgit.git.savannah.gnu.org/cgit/bash.git/tree/CHANGES?h=bash-5.3#n119.
- https://lists.gnu.org/archive/html/bug-bash/2025-07/msg00152.html
---
 pkgs/by-name/re/redo-apenwarr/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/re/redo-apenwarr/package.nix b/pkgs/by-name/re/redo-apenwarr/package.nix
index 4453f3805ce7..cffdff90ba64 100644
--- a/pkgs/by-name/re/redo-apenwarr/package.nix
+++ b/pkgs/by-name/re/redo-apenwarr/package.nix
@@ -45,6 +45,9 @@ stdenv.mkDerivation rec {
     substituteInPlace t/200-shell/nonshelltest.do \
       --replace-fail "/usr/bin/env perl" "${perl}/bin/perl"
 
+    # See https://github.com/apenwarr/redo/pull/47
+    substituteInPlace minimal/do \
+      --replace-fail 'cd "$dodir"' 'cd "''${dodir:-.}"'
   '';
 
   inherit doCheck;
