From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dovecot_pigeonhole: fix darwin build
Date: Thu, 12 Nov 2026 19:37:09 +0000
Message-ID: <587334.patch.ced1fdb9711d@nixpkgs.nixlore.dev>
In-Reply-To: <587334@nixpkgs.nixlore.dev>
References: <587334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587334/commits/ced1fdb9711d0494b10a5499b425f6c4eaf65ab9
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/do/dovecot_pigeonhole/generic.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dovecot_pigeonhole/generic.nix b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
index 9c844d4ffed8..c429d132dba4 100644
--- a/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
+++ b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
@@ -10,6 +10,7 @@
   fetchpatch,
   fetchzip,
   dovecot,
+  icu75,
   openssl,
   pkg-config,
   libstemmer,
@@ -48,7 +49,10 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
     pkg-config
   ]
-  ++ lib.optional (isCurrent && stdenv.hostPlatform.isDarwin) libstemmer
+  ++ lib.optionals (isCurrent && stdenv.hostPlatform.isDarwin) [
+    icu75
+    libstemmer
+  ]
   ++ lib.optionals withLDAP [
     cyrus_sasl
     openldap
