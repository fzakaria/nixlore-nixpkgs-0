From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] direnv: fix build on Darwin with CGO_ENABLED=0 and Go 1.26
Date: Wed, 25 Mar 2026 09:02:53 +0000
Message-ID: <503298.patch.5d19f7a2775b@nixpkgs.nixlore.dev>
In-Reply-To: <503298@nixpkgs.nixlore.dev>
References: <503298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503298/commits/5d19f7a2775bfc3da2365d05197205cafa605b09
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go 1.26 now errors on -linkmode=external when CGO_ENABLED=0, instead
of silently ignoring it. The Makefile adds -linkmode=external on Darwin
to work around a DYLD_INSERT_LIBRARIES issue from macOS 10.10 (2015),
which is no longer relevant. Remove the flag to fix the build.
---
 pkgs/by-name/di/direnv/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/di/direnv/package.nix b/pkgs/by-name/di/direnv/package.nix
index 97f11d335be6..19a5515d2866 100644
--- a/pkgs/by-name/di/direnv/package.nix
+++ b/pkgs/by-name/di/direnv/package.nix
@@ -30,6 +30,10 @@ buildGoModule (finalAttrs: {
 
   # replace the build phase to use the GNUMakefile instead
   buildPhase = ''
+    # Remove -linkmode=external on Darwin as it's incompatible with CGO_ENABLED=0
+    # The original fix (direnv#194) was for macOS 10.10 DYLD_INSERT_LIBRARIES issues
+    # which is no longer relevant
+    substituteInPlace GNUmakefile --replace-fail '-linkmode=external' ""
     make BASH_PATH=$BASH_PATH
   '';
 
