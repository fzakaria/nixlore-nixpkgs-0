From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nim_lk: SIGSEGV: Illegal storage access on darwin using nim 2.2.8.
Date: Wed, 01 Apr 2026 13:50:59 +0000
Message-ID: <505700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505700
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce:

1. Checkout to #496960 
2. Run `nix run .#nim_lk $(nix eval --raw .#nph.src)`
3. Then you get: 
```
SIGSEGV: Illegal storage access. (Attempt to read from nil?)
[1]    1378 segmentation fault  nix run .#nim_lk $(nix eval --raw .#nph.src)
```
### Information:
- Nix info: 
  - system: `"aarch64-darwin"`
  - host os: `Darwin 25.3.0, macOS 26.3.1`
  - multi-user?: `yes`
  - sandbox: `no`
  - version: `nix-env (Nix) 2.31.3`
  - channels(root): `"nixpkgs"`
  - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`
- Backtrace: 
```
* thread #1, queue = 'com.apple.main-thread', stop reason = EXC_BAD_ACCESS (code=1, address=0x87)
  * frame #0: 0x00000002809008c8 libssl.43.dylib`tls1_cleanup_key_block + 24
    frame #1: 0x00000002808e6fb0 libssl.43.dylib`ssl3_clear + 32
    frame #2: 0x0000000280902a98 libssl.43.dylib`tls1_clear + 24
    frame #3: 0x0000000100309fdc libssl.3.dylib`SSL_CTX_new_ex + 204
    frame #4: 0x00000001000292b8 .nim_lk-wrapped`newContext__cherZarg_u1481 + 276
    frame #5: 0x000000010003dff0 .nim_lk-wrapped`getDefaultSSL__cherZuggcpyvrag_u385 + 168
    frame #6: 0x000000010006ed10 .nim_lk-wrapped`getPackageUrl__avz95yx_u1690 + 484
    frame #7: 0x000000010006ff50 .nim_lk-wrapped`generateLockfile__avz95yx_u1740 + 1740
    frame #8: 0x0000000100077dec .nim_lk-wrapped`main__avz95yx_u3307 + 2336
    frame #9: 0x0000000100078a30 .nim_lk-wrapped`NimMainModule + 324
    frame #10: 0x0000000100078bd4 .nim_lk-wrapped`main + 60
    frame #11: 0x0000000181649d54 dyld`start + 7184

```

- Otool run:
```
 run `otool -L /nix/store/*-nim_lk-*/bin/.nim_lk-wrapped
/nix/store/0lh8l0i697ic36ilsi9qdcxcmr75lrnf-nim_lk-20250309/bin/.nim_lk-wrapped:
	/nix/store/r3p3sm0hljbrznasz9wzxmpgn3brzh5x-openssl-3.6.1/lib/libcrypto.3.dylib (compatibility version 3.0.0, current version 3.0.0)
	/nix/store/r3p3sm0hljbrznasz9wzxmpgn3brzh5x-openssl-3.6.1/lib/libssl.3.dylib (compatibility version 3.0.0, current version 3.0.0)
	/System/Library/Frameworks/Security.framework/Versions/A/Security (compatibility version 1.0.0, current version 61123.100.169)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1345.100.2)
```

#### Steps to reproduce backtrace:
1. Build nim_lk with debugger flag enabled.
2 Run readlink on the resulting bin: `readlink -f ./result/bin/nim_lk`
3. cat the path: `cat /nix/store/0lh8l0i697ic36ilsi9qdcxcmr75lrnf-nim_lk-20250309/bin/nim_lk`, find the nim_lk-wrapped exec.
4. From the cat run lldb on the binary: `lldb /nix/store/0lh8l0i697ic36ilsi9qdcxcmr75lrnf-nim_lk-20250309/bin/.nim_lk-wrapped`
5. Configure Path to add nim, nix-prefetch & nix-prefetch-git in lldb: `settings set target.env-vars PATH=/nix/store/scsv40cmmnl6fz66972naxwsgzy7h70l-nim-unwrapped-2.2.8/bin:/nix/store/07h8bjr9g0bkm2mi8qys4qqmg4wh8hii-nix-prefetch-0.4.1/bin:/nix/store/d6kfz311aap1sr223pz6cmbjdafwkp88-nix-prefetch-git-26.05/bin`
6. Run with lldb: `r`
7. Produce a backtrace: `bt`.

### Maintainer Mentions 
@NixOS/nim

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505700
