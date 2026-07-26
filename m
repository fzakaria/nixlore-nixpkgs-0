From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm-luks: drop
Date: Sun, 26 Jul 2026 01:06:11 +0000
Message-ID: <545813.patch.2b71fd4d3175@nixpkgs.nixlore.dev>
In-Reply-To: <545813@nixpkgs.nixlore.dev>
References: <545813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545813/commits/2b71fd4d31751a8697a76fdf242632812d797490
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpm-luks/openssl-1.1.patch | 63 ----------------------
 pkgs/by-name/tp/tpm-luks/package.nix       | 50 -----------------
 pkgs/by-name/tp/tpm-luks/signed-ptr.patch  | 15 ------
 pkgs/top-level/aliases.nix                 |  1 +
 4 files changed, 1 insertion(+), 128 deletions(-)
 delete mode 100644 pkgs/by-name/tp/tpm-luks/openssl-1.1.patch
 delete mode 100644 pkgs/by-name/tp/tpm-luks/package.nix
 delete mode 100644 pkgs/by-name/tp/tpm-luks/signed-ptr.patch

diff --git a/pkgs/by-name/tp/tpm-luks/openssl-1.1.patch b/pkgs/by-name/tp/tpm-luks/openssl-1.1.patch
deleted file mode 100644
index 10132242b345..000000000000
--- a/pkgs/by-name/tp/tpm-luks/openssl-1.1.patch
+++ /dev/null
@@ -1,63 +0,0 @@
-diff --git a/swtpm-utils/lib/hmac.c b/swtpm-utils/lib/hmac.c
-index 5545375..f9bedea 100644
---- a/swtpm-utils/lib/hmac.c
-+++ b/swtpm-utils/lib/hmac.c
-@@ -381,15 +381,19 @@ uint32_t TSS_authhmac(unsigned char *digest, unsigned char *key, unsigned int ke
- /****************************************************************************/
- uint32_t TSS_rawhmac(unsigned char *digest, const unsigned char *key, unsigned int keylen, ...)
-    {
--   HMAC_CTX hmac;
-+   HMAC_CTX* hmac;
-    unsigned int dlen;
-    unsigned char *data;
-    va_list argp;
--   
--#ifdef HAVE_HMAC_CTX_CLEANUP
--   HMAC_CTX_init(&hmac);
--#endif
--   HMAC_Init(&hmac,key,keylen,EVP_sha1());
-+
-+   hmac = HMAC_CTX_new();
-+
-+   if (hmac == NULL)
-+     {
-+     return ERR_MEM_ERR;
-+     }
-+
-+   HMAC_Init_ex(hmac,key,keylen,EVP_sha1(),NULL);
- 
-    va_start(argp,keylen);
-    for (;;)
-@@ -398,15 +402,11 @@ uint32_t TSS_rawhmac(unsigned char *digest, const unsigned char *key, unsigned i
-       if (dlen == 0) break;
-       data = (unsigned char *)va_arg(argp,unsigned char *);
-       if (data == NULL) return ERR_NULL_ARG;
--      HMAC_Update(&hmac,data,dlen);
-+      HMAC_Update(hmac,data,dlen);
-       }
--   HMAC_Final(&hmac,digest,&dlen);
-+   HMAC_Final(hmac,digest,&dlen);
- 
--#ifdef HAVE_HMAC_CTX_CLEANUP
--   HMAC_CTX_cleanup(&hmac);
--#else
--   HMAC_cleanup(&hmac);
--#endif
-+   HMAC_CTX_free(hmac);
-    va_end(argp);
-    return 0;
-    }
-diff --git a/swtpm-utils/lib/keys.c b/swtpm-utils/lib/keys.c
-index 99691b6..6627a1f 100644
---- a/swtpm-utils/lib/keys.c
-+++ b/swtpm-utils/lib/keys.c
-@@ -1249,8 +1249,7 @@ RSA *TSS_convpubkey(pubkeydata *k)
-                 exp);
-    }
-    /* set up the RSA public key structure */
--   rsa->n = mod;
--   rsa->e = exp;
-+   RSA_set0_key(rsa, mod, exp, NULL);
-    return rsa;
-    }
- 
diff --git a/pkgs/by-name/tp/tpm-luks/package.nix b/pkgs/by-name/tp/tpm-luks/package.nix
deleted file mode 100644
index c823073f6d13..000000000000
--- a/pkgs/by-name/tp/tpm-luks/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  gawk,
-  trousers,
-  cryptsetup,
-  openssl,
-}:
-
-stdenv.mkDerivation {
-  pname = "tpm-luks";
-  version = "unstable-2015-07-11";
-
-  src = fetchFromGitHub {
-    owner = "momiji";
-    repo = "tpm-luks";
-    rev = "c9c5b7fdddbcdac1cd4d2ea6baddd0617cc88ffa";
-    sha256 = "sha256-HHyZLZAXfmuimpHV8fOWldZmi4I5uV1NnSmP4E7ZQtc=";
-  };
-
-  patches = [
-    ./openssl-1.1.patch
-    ./signed-ptr.patch
-  ];
-
-  nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [
-    gawk
-    trousers
-    cryptsetup
-    openssl
-  ];
-
-  installPhase = ''
-    mkdir -p $out
-    make install DESTDIR=$out
-    mv $out/$out/sbin $out/bin
-    rm -r $out/nix
-  '';
-
-  meta = {
-    description = "LUKS key storage in TPM NVRAM";
-    homepage = "https://github.com/shpedoikal/tpm-luks/";
-    maintainers = [ ];
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/tp/tpm-luks/signed-ptr.patch b/pkgs/by-name/tp/tpm-luks/signed-ptr.patch
deleted file mode 100644
index 83e356a4ef9e..000000000000
--- a/pkgs/by-name/tp/tpm-luks/signed-ptr.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/swtpm-utils/getcapability.c b/swtpm-utils/getcapability.c
-index 7359ba3..17b4324 100644
---- a/swtpm-utils/getcapability.c
-+++ b/swtpm-utils/getcapability.c
-@@ -480,7 +480,8 @@ int main(int argc, char *argv[])
- 				  }
- 
- 				  if (c) {
--				      char pcrmap[4], *pf;
-+				      char pcrmap[4];
-+				      unsigned char *pf;
- 
- 				      memcpy(pcrmap, ndp.pcrInfoRead.pcrSelection.pcrSelect,
- 					     ndp.pcrInfoRead.pcrSelection.sizeOfSelect);
-
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1e50ef0cadbc..ede645eb4e93 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2301,6 +2301,7 @@ mapAliases {
   tor-browser-bundle-bin = throw "'tor-browser-bundle-bin' has been renamed to/replaced by 'tor-browser'"; # Converted to throw 2025-10-27
   tora = throw "'tora' has been removed due to outdated KF5 dependencies."; # Added 2026-05-01
   torrent7z = throw "torrent7z is unmaintained and used a p7zip version from 2009. Consider using p7zip with the arguments to remove entropy instead"; # added 2026-05-09
+  tpm-luks = throw "'tpm-luks' has been removed due to a lack of maintenance"; # Added 2026-07-27
   tracker = throw "'tracker' has been renamed to/replaced by 'tinysparql'"; # Converted to throw 2025-10-27
   tracker-miners = throw "'tracker-miners' has been renamed to/replaced by 'localsearch'"; # Converted to throw 2025-10-27
   transfig = throw "'transfig' has been renamed to/replaced by 'fig2dev'"; # Converted to throw 2025-10-27
