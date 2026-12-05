From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg_25_experimental: init at 2.5.24
Date: Sat, 05 Dec 2026 13:00:47 +0000
Message-ID: <515601.c7438394187@nixpkgs.nixlore.dev>
In-Reply-To: <515601@nixpkgs.nixlore.dev>
References: <515601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515601#issuecomment-7438394187
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased against master and used the newest freepg commit.

I had to fix the 0023 patch. 
```diff
--- /nix/store/99hgv5x4qfwvrmb5p28f3zl0vczhvj47-source/master-freepg/0023-gpg-Reintroduce-openpgp-as-distinct-from-rfc4880.patch1970-01-01 01:00:01.000000000 +0100
+++ pkgs/by-name/gn/gnupg_25_experimental/0023-gpg-Reintroduce-openpgp-as-distinct-from-rfc4880.patch	2026-12-05 13:54:38.299084335 +0100
@@ -146,17 +146,13 @@
  
      case CO_PGP7:
 diff --git a/g10/options.h b/g10/options.h
-index 5512ecb11..94ce556f9 100644
 --- a/g10/options.h
 +++ b/g10/options.h
-@@ -407,6 +407,7 @@ EXTERN_UNLESS_MAIN_MODULE int memory_stat_debug_mode;
+@@ -418,6 +418,7 @@
  /* Compliance test macros.  */
  #define GNUPG   (opt.compliance==CO_GNUPG || opt.compliance==CO_DE_VS \
-                 || opt.compliance==CO_FIPS)
+                  || opt.compliance==CO_FIPS)
 +#define OPENPGP (opt.compliance==CO_OPENPGP)
  #define RFC2440 (opt.compliance==CO_RFC2440)
  #define RFC4880 (opt.compliance==CO_RFC4880)
  #define PGP7    (opt.compliance==CO_PGP7)
--- 
-2.39.5
-
```
