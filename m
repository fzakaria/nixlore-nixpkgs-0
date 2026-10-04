From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssh: allow building with SELinux support
Date: Sun, 04 Oct 2026 10:53:15 +0000
Message-ID: <570124.patch.46dc8bd859bd@nixpkgs.nixlore.dev>
In-Reply-To: <570124@nixpkgs.nixlore.dev>
References: <570124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570124/commits/46dc8bd859bd6ab8e3180ae520fdb8c930c5e6e9
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index d93f51d24cfd..2d59895f0dec 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -31,6 +31,8 @@
   etcDir ? null,
   withKerberos ? false,
   withLdns ? true,
+  withSelinux ? false,
+  libselinux,
   krb5,
   libfido2,
   libxcrypt,
@@ -99,6 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withKerberos krb5
   ++ lib.optional withLdns ldns
   ++ lib.optional withPAM pam
+  ++ lib.optional withSelinux libselinux
   ++ lib.optionals withAudit [
     audit
     libcap_ng
@@ -151,6 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional stdenv.hostPlatform.isOpenBSD "--with-bsd-auth"
   ++ lib.optional withLinuxMemlock "--with-linux-memlock-onfault"
   ++ lib.optional withAudit "--with-audit=linux"
+  ++ lib.optional withSelinux "--with-selinux"
   ++ extraConfigureFlags;
 
   buildFlags = [ "SSH_KEYSIGN=ssh-keysign" ];
