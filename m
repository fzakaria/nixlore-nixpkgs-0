From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl_3_5: disable afalg engine
Date: Tue, 10 Nov 2026 21:56:15 +0000
Message-ID: <586428.patch.c3507349d0ca@nixpkgs.nixlore.dev>
In-Reply-To: <586428@nixpkgs.nixlore.dev>
References: <586428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586428/commits/c3507349d0caccbd20b29a780b53689cd2c3717f
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the linux kernel starting at 7.3 restricts access to AF_ALG and probably
will drop this interface in the future. 4.0 and above dropped it along
with engine support in https://github.com/openssl/openssl/commit/2db3f8cf8b432f0c39b619dd92269a732256449e.

this seems extremely unlikely to cause breakage, as this is a nichely
used API which was already linux-only and we had disabled on
aarch64-linux as well.

Co-authored-by: Markus Theil <theil.markus@gmail.com>
(cherry picked from commit 629ce2a144ba7ef67eea7f6c430cd4ad49d76c18)
---
 pkgs/development/libraries/openssl/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index b09701b7aaae..7786719157f0 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -225,7 +225,11 @@ let
       # We select KTLS here instead of the configure-time detection (which we patch out).
       # KTLS should work on FreeBSD 13+ as well, so we could enable it if someone tests it.
       ++ lib.optional (lib.versionAtLeast version "3.0.0" && enableKTLS) "enable-ktls"
-      ++ lib.optional (lib.versionAtLeast version "1.1.1" && stdenv.hostPlatform.isAarch64) "no-afalgeng"
+      # Linux kernel starting with 7.3 restricts the access to AF_ALG and
+      # probably will drop this interface in the future. 4.0 and above dropped
+      # it along with engine support in
+      # https://github.com/openssl/openssl/commit/2db3f8cf8b432f0c39b619dd92269a732256449e
+      ++ lib.optional (lib.versionOlder version "4.0") "no-afalgeng"
       # OpenSSL needs a specific `no-shared` configure flag.
       # See https://wiki.openssl.org/index.php/Compilation_and_Installation#Configure_Options
       # for a comprehensive list of configuration options.
