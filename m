From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: NVIDIA version 570.181
Date: Fri, 05 Sep 2025 02:26:38 +0000
Message-ID: <440006.c3256859442@nixpkgs.nixlore.dev>
In-Reply-To: <440006@nixpkgs.nixlore.dev>
References: <440006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440006#issuecomment-3256859442
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magicquark thanks for the tips, and trying to reproduce reported issue!

I'm much interested in root cause solutions so am currently investigating if OpenSSL version differences be where _fingers of blame_ should be pointed.

Arch (`6.16.3-arch1-1` 2025-09-04) seems to supply OpenSSL version `3.5.2` where as the `NixOS/nixpkgs:nixos-unstable` branch provides OpenSSL version `3.5.1`, so I'm currently trying a rebuild with the following patch applied;

```diff
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 8b3454bf3f6b..4a09239b688d 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -386,8 +386,8 @@ in
   };
 
   openssl_3_5 = common {
-    version = "3.5.1";
-    hash = "sha256-UpBDsVz/pfNgd6TQr4Pz3jmYBxgdYHRB1zQZbYibZB8=";
+    version = "3.5.2";
+    hash = "sha256-xTpH5eRByTDDkoz3v2+wDl0Sm2MOCqhzsIJYZW5zRew=";
 
     patches = [
       ./3.0/nix-ssl-cert-file.patch
```

... which has been chugging along for a _bit_ over an hour x-)

Currently at the `4/125/198` phase and no NVIDIA related output prior to;

```
[4/125/198 built, 234 copied (5480.1/5480.9 MiB), 1450.7 MiB DL] building libpsl-0.21.5 (autoreconfPhase): fuzz/Makefile.am: installing 'build-aux/depcomp'
```

... which doesn't inspire confidence I'll be able to report success/failure for this avenue anytime soon.  Considering how integral OpenSSL be to other things, this might be a _future me_ task to kick-off tomorrow morning.
