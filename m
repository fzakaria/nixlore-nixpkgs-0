From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerd-font-patcher: provide glyphnames.json
Date: Fri, 10 Apr 2026 20:03:11 +0000
Message-ID: <508732.patch.ca073ba9f3fd@nixpkgs.nixlore.dev>
In-Reply-To: <508732@nixpkgs.nixlore.dev>
References: <508732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508732/commits/ca073ba9f3fda39b4fac383267c4849247483907
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not 100% sure what this file is used for, but nerd-font-patcher
expects to be able to find it, and produces a warning message when it
can't.  This prevents that warning message appearing.

Install the file into $out/share, and patch the location in the
nerd-font-patcher script.  The upstream code expects the file in the
same directory as the executable, but I don't think it lives in
$out/bin.
---
 pkgs/by-name/ne/nerd-font-patcher/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ne/nerd-font-patcher/package.nix b/pkgs/by-name/ne/nerd-font-patcher/package.nix
index c1577807bcce..e338473924c7 100644
--- a/pkgs/by-name/ne/nerd-font-patcher/package.nix
+++ b/pkgs/by-name/ne/nerd-font-patcher/package.nix
@@ -21,12 +21,17 @@ python3Packages.buildPythonApplication (finalAttrs: {
   patches = [
     ./use-nix-paths.patch
   ];
+  postPatch = ''
+    substituteInPlace font-patcher \
+      --replace-fail "'glyphnames.json'" "'../share/glyphnames.json'"
+  '';
 
   dontBuild = true;
 
   installPhase = ''
     mkdir -p $out/bin $out/share $out/lib
     install -Dm755 font-patcher $out/bin/nerd-font-patcher
+    install -Dm644 glyphnames.json $out/share/glyphnames.json
     cp -ra src/glyphs $out/share/
     cp -ra bin/scripts/name_parser $out/lib/
   '';
