From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fetchtorrent: actually fail tests when they fail
Date: Sat, 07 Mar 2026 00:11:02 +0000
Message-ID: <497402.patch.d0a09641e430@nixpkgs.nixlore.dev>
In-Reply-To: <497402@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402/commits/d0a09641e4309f2f765a69ac2690b5855a53c4c9
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only an issue in these tests because we're deleting the test
output and relying on the derivation to exit with a non-zero exit code.
Usually, if fetching a torrent fails, the output hash will
differ (modulo issues with TOFU).
---
 pkgs/build-support/fetchtorrent/tests.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchtorrent/tests.nix b/pkgs/build-support/fetchtorrent/tests.nix
index bfefdb942ddf..c4f61aa30ad9 100644
--- a/pkgs/build-support/fetchtorrent/tests.nix
+++ b/pkgs/build-support/fetchtorrent/tests.nix
@@ -47,7 +47,7 @@ let
     pushd "$out" &&
     sha512sum --check --strict ${./test-hashes.sha512sum} &&
     sed 's/.*  //' ${./test-hashes.sha512sum} | xargs rm --verbose &&
-    popd
+    popd || exit 1
   '';
   unflattened.postFetch = ''
     pushd "$out" &&
@@ -56,7 +56,7 @@ let
     sed 's/.*  //' ${./test-hashes.sha512sum} | xargs rm --verbose &&
     popd &&
     rm --dir --verbose Sintel &&
-    popd
+    popd || exit 1
   '';
 
   fetchtorrentWithHash =
