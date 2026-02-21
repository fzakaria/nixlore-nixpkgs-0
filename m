From: "Michael Adler" <therisen06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/52] aerc: wrap show-ics-details.py to fix missing deps
Date: Sat, 21 Feb 2026 14:28:22 +0000
Message-ID: <492790.patch.20af491de169@nixpkgs.nixlore.dev>
In-Reply-To: <492790@nixpkgs.nixlore.dev>
References: <492790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492790/commits/20af491de169fb017368b7c0180a195f296b419a
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The show-ics-details.py filter requires the Python package 'vobject',
which is correctly specified in 'pythonPath'. However, the filter
was not wrapped, causing it to fail at runtime due to the missing
dependency.
---
 pkgs/by-name/ae/aerc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ae/aerc/package.nix b/pkgs/by-name/ae/aerc/package.nix
index 401830d85a39..98bbe2ff207c 100644
--- a/pkgs/by-name/ae/aerc/package.nix
+++ b/pkgs/by-name/ae/aerc/package.nix
@@ -61,6 +61,7 @@ buildGoModule (finalAttrs: {
     runHook preInstall
 
     make $makeFlags GOFLAGS="$GOFLAGS${lib.optionalString withNotmuch " -tags=notmuch"}" install
+    wrapPythonProgramsIn "$out/libexec/" "''${pythonPath[*]}"
 
     runHook postInstall
   '';
