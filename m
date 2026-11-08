From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openssh: link libxcrypt when not using PAM
Date: Sun, 08 Nov 2026 02:42:32 +0000
Message-ID: <584802.patch.80d1536c5d19@nixpkgs.nixlore.dev>
In-Reply-To: <584802@nixpkgs.nixlore.dev>
References: <584802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584802/commits/80d1536c5d195f48be0f0fa27ccea73bef0b273c
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation:  OpenSSH's built-in password check (used when sshd is built
without PAM, or with UsePAM=no) needs crypt(3).  Always link libxcrypt instead of
relying on the libc's crypt implementation:

* glibc >= 2.39 no longer provides crypt(3) in libc.  Without libxcrypt
  OpenSSH falls back to OpenSSL's DES-only DES_crypt(), so password
  authentication with UsePAM=false cannot verify modern hashes.
* musl's crypt(3) does not support yescrypt, which is NixOS's default
  password hash.  The PAM stack already uses libxcrypt, so using it here
  as well makes the non-PAM path verify the same hashes.
* Using the same implementation everywhere keeps behaviour consistent.

libxcrypt supports all platforms OpenSSH is built for.
---
 pkgs/tools/networking/openssh/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 0870ca60bd81..5f0ea84bc385 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -101,6 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withKerberos krb5
   ++ lib.optional withLdns ldns
   ++ lib.optional withPAM pam
+  ++ lib.optional (!withPAM) libxcrypt
   ++ lib.optional withSelinux libselinux
   ++ lib.optionals withAudit [
     audit
