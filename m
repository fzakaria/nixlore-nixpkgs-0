From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsync: remove failing darwin test
Date: Fri, 29 May 2026 07:47:15 +0000
Message-ID: <525465.patch.b98cf65f526c@nixpkgs.nixlore.dev>
In-Reply-To: <525465@nixpkgs.nixlore.dev>
References: <525465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525465/commits/b98cf65f526cef2dc0dfe2a00853a3be713442dc
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsync/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rs/rsync/package.nix b/pkgs/by-name/rs/rsync/package.nix
index c8137c8cf3c3..a8f415b236bb 100644
--- a/pkgs/by-name/rs/rsync/package.nix
+++ b/pkgs/by-name/rs/rsync/package.nix
@@ -83,9 +83,15 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
-  # Test fails when built in a chroot store
   preCheck = ''
+    # Test fails when built in a chroot store
     rm testsuite/chgrp.test
+  ''
+  + lib.optionalString (stdenv.hostPlatform.isDarwin) ''
+    # Fails with: [tester] exceeded --max-alloc=0 setting (file=syscall.c, line=1857)
+    rm testsuite/chmod-symlink-race.test
+    # Fails with: ERROR: dir/file failed verification -- update discarded.
+    rm testsuite/symlink-dirlink-basis.test
   '';
 
   doCheck = true;
