From: "lzcunt" <lzcunt@rawr.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: disable filesystem tests that fail on ZFS systems
Date: Sun, 20 Sep 2026 09:34:40 +0000
Message-ID: <565182.patch.72c32296010e@nixpkgs.nixlore.dev>
In-Reply-To: <565182@nixpkgs.nixlore.dev>
References: <565182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565182/commits/72c32296010ed49592c13345701a3bc296ba4bf4
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index f20fdd8eaf3e..e377b8beaa1f 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -571,7 +571,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Fails reproducibly on ZFS on Linux with formD normalization
     disable_test t0021-conversion
+    disable_test t0050-filesystem
     disable_test t3910-mac-os-precompose
+    disable_test t7527-builtin-fsmonitor
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     # XXX: Some tests added in 2.24.0 fail.
