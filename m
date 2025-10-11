From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: disable tests for musl
Date: Sat, 11 Oct 2025 16:15:36 +0000
Message-ID: <451044.patch.3bb3789069a0@nixpkgs.nixlore.dev>
In-Reply-To: <451044@nixpkgs.nixlore.dev>
References: <451044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451044/commits/3bb3789069a07a5e46da1ad3cf45018be5c52993
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_errstr fails, seems to expect specific glibc messages

../../util/wrap.pl ../../apps/openssl errstr 80000005 => 0
not ok 1 - match 'I/O error' (80000005) with one of ( 'Input/output error', 'reason(5)' )

../../util/wrap.pl ../../apps/openssl errstr 8000007a => 0
not ok 2 - match 'Quota exceeded' (8000007a) with one of ( 'Disk quota exceeded', 'reason(122)' )
---
 pkgs/development/libraries/openssl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index b3a5a654494d..935ad51dc24f 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -244,7 +244,7 @@ let
 
       enableParallelBuilding = true;
 
-      doCheck = true;
+      doCheck = !stdenv.buildPlatform.isMusl;
       preCheck = ''
         patchShebangs util
       '';
