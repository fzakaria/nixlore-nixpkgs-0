From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdb: make sure python modules are precompiled
Date: Sat, 26 Sep 2026 11:13:52 +0000
Message-ID: <567146.patch.86107809b6ad@nixpkgs.nixlore.dev>
In-Reply-To: <567146@nixpkgs.nixlore.dev>
References: <567146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567146/commits/86107809b6ad91013a57df7e9045c3254bd40938
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before, only the pyc's for the python files that happened to be
included in the check phase were included in the cache. This makes
sure they're all cached.

Having the cache files be introduced as a side effect of the check
phase also has the problem that their timestamps are not stripped,
since that happens in the fixup phase.

Fixes #467130
---
 pkgs/by-name/gd/gdb/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gd/gdb/package.nix b/pkgs/by-name/gd/gdb/package.nix
index 9fab3131d76e..430f861c6d42 100644
--- a/pkgs/by-name/gd/gdb/package.nix
+++ b/pkgs/by-name/gd/gdb/package.nix
@@ -198,6 +198,9 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     # Remove Info files already provided by Binutils and other packages.
     rm -v $out/share/info/bfd.info
+
+    # Make sure pyc files are generated before fixup
+    python3 -m compileall $out/share/gdb/python/gdb
   '';
 
   doInstallCheck = true;
