From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.i686-embedded.OVMF
Date: Mon, 29 Dec 2025 21:27:00 +0000
Message-ID: <474967.c3697578824@nixpkgs.nixlore.dev>
In-Reply-To: <474967@nixpkgs.nixlore.dev>
References: <474967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474967#issuecomment-3697578824
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream removed support for IA32 in 202511. You’ll need to stick with 202508 or earlier if you need this. [tianocore/edk2#11442](https://github.com/tianocore/edk2/pull/11442)

Thanks for the answer! 

Sorry if this is not the right place to ask, but do you know of any version that compiles for i686? I tried overriding the version to 202508, 202508.1 in ustable and just overlaying the package from previous stable version (25.05, 24.11, 24.05) but the build always fails. Of course, by overriding the version or using the derivations from recent tags, the main issue is the `newlib` breakage, but even fixing that (by applying the necessary patch), the build of OVMF itself still breaks

```nix
            overlays = [
              (final: prev: {
                newlib = prev.newlib.overrideAttrs (oldAttrs: {
                  patches = (oldAttrs.patches or [ ]) ++ [
                    (prev.fetchpatch {
                      name = "0002-newlib-Fix-i386-libgloss-support.patch";
                      url = "https://sourceware.org/git/?p=newlib-cygwin.git;a=patch;h=351842d55ee50fab672818b72f2c6bf3be1772bd;hp=4a1144dc540423b422dbec27eb433bc7dc725ae8";
                      hash = "sha256-GMx9nQKJEnXbA5HFczp3xjrrU94j1oXq4lIjEf0um9Y=";
                    })
                  ];
                });
                edk2 = prev.edk2.overrideAttrs (oldAttrs: rec {
                  version = "202508.1";

                  srcWithVendoring = prev.fetchFromGitHub {
                    owner = "tianocore";
                    repo = "edk2";
                    tag = "edk2-stable${version}";
                    fetchSubmodules = true;
                    hash = "sha256-BgNNKA+YFeaZDm1mLzBN3VA7RAwNT9MXV3JX5ZLrFOo=";
                  };

                  src = prev.applyPatches {
                    name = "edk2-${version}-unvendored-src";
                    src = srcWithVendoring;
                    inherit (oldAttrs.src) patches postPatch;
                  };
                });
              })
            ];
```

```
...
"i686-elf-objcopy"  /build/edk2-202508.1-unvendored-src/Build/OvmfIa32/RELEASE_GCC5/IA32/MdeModulePkg/Bus/Ata/AtaAtapiPassThru/AtaAtapiPassThru/DEBUG/AtaAtapiPassThruDxe.dll
cp -p -f /build/edk2-202508.1-unvendored-src/Build/OvmfIa32/RELEASE_GCC5/IA32/MdeModulePkg/Bus/Ata/AtaAtapiPassThru/AtaAtapiPassThru/DEBUG/AtaAtapiPassThruDxe.dll /build/edk2-202508.1-unvendored-src/Build/OvmfIa32/RELEASE_GCC5/IA32/MdeModulePkg/Bus/Ata/AtaAtapiPassThru/AtaAtapiPassThru/DEBUG/AtaAtapiPassThruDxe.debug
"i686-elf-objcopy" --strip-unneeded -R .eh_frame /build/edk2-202508.1-unvendored-src/Build/OvmfIa32/RELEASE_GCC5/IA32/MdeModulePkg/Bus/Ata/AtaAtapiPassThru/AtaAtapiPassThru/DEBUG/AtaAtapiPassThruDxe.dll
/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/bio/bio_cb.c: In function ‘BIO_debug_callback_ex’:
/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/bio/bio_cb.c:47:46: error: format ‘%zu’ expects argument of type ‘size_t’, but argument 5 has type ‘unsigned int’ [-Werror=format=]
   47 |             BIO_snprintf(p, left, "read(%d,%zu) - %s fd=%d\n",
      |                                            ~~^
      |                                              |
      |                                              long unsigned int
      |                                            %u
   48 |                          bio->num, len,
      |                                    ~~~
      |                                    |
      |                                    unsigned int
/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/bio/bio_cb.c:51:46: error: format ‘%zu’ expects argument of type ‘size_t’, but argument 5 has type ‘unsigned int’ [-Werror=format=]
   51 |             BIO_snprintf(p, left, "read(%d,%zu) - %s\n",
      |                                            ~~^
      |                                              |
      |                                              long unsigned int
      |                                            %u
   52 |                     bio->num, len, bio->method->name);
      |                               ~~~
      |                               |
      |                               unsigned int
/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/bio/bio_cb.c:56:47: error: format ‘%zu’ expects argument of type ‘size_t’, but argument 5 has type ‘unsigned int’ [-Werror=format=]
   56 |             BIO_snprintf(p, left, "write(%d,%zu) - %s fd=%d\n",
      |                                             ~~^
      |                                               |
      |                                               long unsigned int
      |                                             %u
   57 |                          bio->num, len,
      |                                    ~~~
      |                                    |
      |                                    unsigned int
/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/bio/bio_cb.c:60:47: error: format ‘%zu’ expects argument of type ‘size_t’, but argument 5 has type ‘unsigned int’ [-Werror=format=]
   60 |             BIO_snprintf(p, left, "write(%d,%zu) - %s\n",
      |                                             ~~^
      |                                               |
      |                                               long unsigned int
      |                                             %u
   61 |                          bio->num, len, bio->method->name);
      |                                    ~~~
      |                                    |
      |                                    unsigned int
/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/bio/bio_cb.c:67:39: error: format ‘%zu’ expects argument of type ‘size_t’, but argument 4 has type ‘unsigned int’ [-Werror=format=]
   67 |         BIO_snprintf(p, left, "gets(%zu) - %s\n", len,
      |                                     ~~^           ~~~
      |                                       |           |
      |                                       |           unsigned int
      |                                       long unsigned int
      |                                     %u
/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/bio/bio_cb.c:76:43: error: format ‘%zu’ expects argument of type ‘size_t’, but argument 4 has type ‘unsigned int’ [-Werror=format=]
   76 |         BIO_snprintf(p, left, "recvmmsg(%zu) - %s",
      |                                         ~~^
      |                                           |
      |                                           long unsigned int
      |                                         %u
   77 |                      args->num_msg, bio->method->name);
      |                      ~~~~~~~~~~~~~
      |                          |
      |                          unsigned int
/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/bio/bio_cb.c:81:43: error: format ‘%zu’ expects argument of type ‘size_t’, but argument 4 has type ‘unsigned int’ [-Werror=format=]
   81 |         BIO_snprintf(p, left, "sendmmsg(%zu) - %s",
      |                                         ~~^
      |                                           |
      |                                           long unsigned int
      |                                         %u
   82 |                      args->num_msg, bio->method->name);
      |                      ~~~~~~~~~~~~~
      |                          |
      |                          unsigned int
/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/bio/bio_cb.c:85:60: error: format ‘%zu’ expects argument of type ‘size_t’, but argument 5 has type ‘unsigned int’ [-Werror=format=]
   85 |         BIO_snprintf(p, left, "read return %d processed: %zu\n", ret, l);
      |                                                          ~~^          ~
      |                                                            |          |
      |                                                            |          unsigned int
      |                                                            long unsigned int
      |                                                          %u
/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/bio/bio_cb.c:88:61: error: format ‘%zu’ expects argument of type ‘size_t’, but argument 5 has type ‘unsigned int’ [-Werror=format=]
   88 |         BIO_snprintf(p, left, "write return %d processed: %zu\n", ret, l);
      |                                                           ~~^          ~
      |                                                             |          |
      |                                                             |          unsigned int
      |                                                             long unsigned int
      |                                                           %u
/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/bio/bio_cb.c:91:60: error: format ‘%zu’ expects argument of type ‘size_t’, but argument 5 has type ‘unsigned int’ [-Werror=format=]
   91 |         BIO_snprintf(p, left, "gets return %d processed: %zu\n", ret, l);
      |                                                          ~~^          ~
      |                                                            |          |
      |                                                            |          unsigned int
      |                                                            long unsigned int
      |                                                          %u
/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/bio/bio_cb.c:94:60: error: format ‘%zu’ expects argument of type ‘size_t’, but argument 5 has type ‘unsigned int’ [-Werror=format=]
   94 |         BIO_snprintf(p, left, "puts return %d processed: %zu\n", ret, l);
      |                                                          ~~^          ~
      |                                                            |          |
      |                                                            |          unsigned int
      |                                                            long unsigned int
      |                                                          %u
/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/bio/bio_cb.c:100:54: error: format ‘%zu’ expects argument of type ‘size_t’, but argument 4 has type ‘unsigned int’ [-Werror=format=]
  100 |         BIO_snprintf(p, left, "recvmmsg processed: %zu\n", len);
      |                                                    ~~^     ~~~
      |                                                      |     |
      |                                                      |     unsigned int
      |                                                      long unsigned int
      |                                                    %u
/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/bio/bio_cb.c:104:54: error: format ‘%zu’ expects argument of type ‘size_t’, but argument 4 has type ‘unsigned int’ [-Werror=format=]
  104 |         BIO_snprintf(p, left, "sendmmsg processed: %zu\n", len);
      |                                                    ~~^     ~~~
      |                                                      |     |
      |                                                      |     unsigned int
      |                                                      long unsigned int
      |                                                    %u
"i686-elf-objcopy"  /build/edk2-202508.1-unvendored-src/Build/OvmfIa32/RELEASE_GCC5/IA32/MdeModulePkg/Bus/Ata/AtaAtapiPassThru/AtaAtapiPassThru/DEBUG/AtaAtapiPassThruDxe.dll
cc1: all warnings being treated as errors
make: *** [GNUmakefile:3056: /build/edk2-202508.1-unvendored-src/Build/OvmfIa32/RELEASE_GCC5/IA32/CryptoPkg/Library/OpensslLib/OpensslLibCrypto/OUTPUT/openssl/crypto/bio/bio_cb.obj] Error 1
@/build/edk2-202508.1-unvendored-src/Build/OvmfIa32/RELEASE_GCC5/IA32/CryptoPkg/Library/OpensslLib/OpensslLibCrypto/OUTPUT/cc_resp.txt
 -g -Os -fshort-wchar -fno-builtin -fno-strict-aliasing -Wall -Werror -Wno-array-bounds -include AutoGen.h -fno-common -fstack-protector -ffunction-sections -fdata-sections -DSTRING_ARRAY_NAME=OpensslLibCryptoStrings -mstack-protector-guard=global -m32 -march=i586 -malign-double -D EFI32 -fno-asynchronous-unwind-tables -Wno-address -fno-omit-frame-pointer -fno-pic -fno-pie -flto -Wno-unused-but-set-variable -Wno-unused-const-variable -U_WIN32 -U_WIN64 -DL_ENDIAN -DOPENSSL_SMALL_FOOTPRINT -D_CRT_SECURE_NO_DEPRECATE -D_CRT_NONSTDC_NO_DEPRECATE -DEDK2_OPENSSL_NOEC=1 -DOPENSSL_NO_ASM  -Wno-error=maybe-uninitialized -Wno-error=unused-but-set-variable -Wno-unused-but-set-variable -DMDEPKG_NDEBUG -mno-mmx -mno-sse -D DISABLE_NEW_DEPRECATED_INTERFACES -D ENABLE_MD5_DEPRECATED_INTERFACES -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/OpensslStub -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/OpensslGen/providers/common/der -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/OpensslGen/crypto -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/ssl/record/methods -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/providers/implementations/skeymgmt -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/providers/implementations/signature -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/providers/implementations/rands/seeding -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/providers/implementations/rands -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/providers/implementations/macs -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/providers/implementations/keymgmt -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/providers/implementations/kem -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/providers/implementations/kdfs -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/providers/implementations/exchange -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/providers/implementations/encode_decode -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/providers/implementations/digests -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/providers/implementations/ciphers -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/providers/implementations/asymciphers -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/providers/common -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/providers/common/der -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/providers -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/x509 -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/ui -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/txt_db -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/thread -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/thread/arch -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/stack -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/sm3 -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/sha -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/rsa -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/rand -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/property -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/pkcs7 -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/pem -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/objects -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/modes -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/md5 -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/lhash -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/kdf -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/http -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/hpke -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/hmac -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/hashtable -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/ffc -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/evp -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/ess -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/err -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/encode_decode -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/dso -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/dh -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/conf -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/comp -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/buffer -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/bn -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/bio -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/async -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/async/arch -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/asn1 -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/crypto/aes -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/ms -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib -I/build/edk2-202508.1-unvendored-src/Build/OvmfIa32/RELEASE_GCC5/IA32/CryptoPkg/Library/OpensslLib/OpensslLibCrypto/DEBUG -I/build/edk2-202508.1-unvendored-src/MdePkg -I/build/edk2-202508.1-unvendored-src/MdePkg/Include -I/build/edk2-202508.1-unvendored-src/MdePkg/Test/UnitTest/Include -I/build/edk2-202508.1-unvendored-src/MdePkg/Test/Mock/Include -I/build/edk2-202508.1-unvendored-src/MdePkg/Library/MipiSysTLib/mipisyst/library/include -I/build/edk2-202508.1-unvendored-src/MdePkg/Include/Ia32 -I/build/edk2-202508.1-unvendored-src/CryptoPkg -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Include -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Private -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/Include -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/include -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/providers/common/include -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/providers/fips/include -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/providers/implementations/include -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/OpensslGen/include -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/OpensslGen/providers/common/include -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/MbedTlsLib/Include -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/MbedTlsLib/mbedtls/include -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/MbedTlsLib/mbedtls/include/mbedtls -I/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/MbedTlsLib/mbedtls/library



build.py...
 : error 7000: Failed to execute command
	make tbuild [/build/edk2-202508.1-unvendored-src/Build/OvmfIa32/RELEASE_GCC5/IA32/CryptoPkg/Library/OpensslLib/OpensslLibCrypto]


build.py...
 : error F002: Failed to build module
	/build/edk2-202508.1-unvendored-src/CryptoPkg/Library/OpensslLib/OpensslLibCrypto.inf [IA32, GCC5, RELEASE]

- Failed -
Build end time: 21:22:01, Dec.29 2025
Build total time: 00:00:24
```
