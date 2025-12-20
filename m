From: "whispers" <dawnofmidnight@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgpdump: include upstream patch for gcc 15
Date: Sat, 20 Dec 2025 00:58:55 +0000
Message-ID: <472562.patch.1d4af10b0801@nixpkgs.nixlore.dev>
In-Reply-To: <472562@nixpkgs.nixlore.dev>
References: <472562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472562/commits/1d4af10b0801d8f381d0f59e1e790a54840cb23f
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 15 defaulting to C23 broke the use of empty parameter lists to allow
any parameters. Upstream pgpdump fixed this, but the fix is not yet
present in a release, so we include this patch from upstream.
---
 pkgs/by-name/pg/pgpdump/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/pg/pgpdump/package.nix b/pkgs/by-name/pg/pgpdump/package.nix
index 1c0d4de41615..0bc0b051f683 100644
--- a/pkgs/by-name/pg/pgpdump/package.nix
+++ b/pkgs/by-name/pg/pgpdump/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   supportCompressedPackets ? true,
   zlib,
   bzip2,
@@ -18,6 +19,16 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-JKedgHCTDnvLyLR3nGl4XFAaxXDU1TgHrxPMlRFwtBo=";
   };
 
+  patches = [
+    # Fix for GCC 15. Remove on next package update.
+    # https://github.com/kazu-yamamoto/pgpdump/pull/45
+    (fetchpatch2 {
+      name = "fix-c23-compatibility.patch";
+      url = "https://github.com/kazu-yamamoto/pgpdump/commit/541442dc04259bde680b46742522177be40cc065.patch?full_index=1";
+      hash = "sha256-ye+B8hy0etGcwCG9pD0jCnrg+U5VpFkERad61CexW9Y=";
+    })
+  ];
+
   buildInputs = lib.optionals supportCompressedPackets [
     zlib
     bzip2
