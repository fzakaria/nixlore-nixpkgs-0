From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rhash-1.4.6
Date: Fri, 22 May 2026 15:09:03 +0000
Message-ID: <519825.c4519898924@nixpkgs.nixlore.dev>
In-Reply-To: <519825@nixpkgs.nixlore.dev>
References: <519825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519825#issuecomment-4519898924
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ objdump -d /nix/store/fv55biiqmn8hm56p9jjbmw8dfi0j4ai2-rhash-1.4.6/lib/librhash.so | grep -E -A 5 -B 2 "(162ed|11e17|1232b|8ae8|b382|18f8c):"    8ae2:       41 01 f0                add    %esi,%r8d
    8ae5:       44 31 c7                xor    %r8d,%edi
    8ae8:       66 41 0f 3a 22 c0 01    pinsrd $0x1,%r8d,%xmm0
    8aef:       c1 cf 08                ror    $0x8,%edi
    8af2:       41 01 fb                add    %edi,%r11d
    8af5:       89 bc 24 a0 00 00 00    mov    %edi,0xa0(%rsp)
    8afc:       44 31 de                xor    %r11d,%esi
    8aff:       44 89 9c 24 9c 00 00    mov    %r11d,0x9c(%rsp)
--
    b37b:       66 41 0f 6e cb          movd   %r11d,%xmm1
    b380:       89 ce                   mov    %ecx,%esi
    b382:       66 0f 3a 22 c1 01       pinsrd $0x1,%ecx,%xmm0
    b388:       8b 4c 24 a4             mov    -0x5c(%rsp),%ecx
    b38c:       89 44 24 a8             mov    %eax,-0x58(%rsp)
    b390:       31 eb                   xor    %ebp,%ebx
    b392:       66 0f 3a 22 c8 01       pinsrd $0x1,%eax,%xmm1
    b398:       48 8b 44 24 b0          mov    -0x50(%rsp),%rax
--
   11e0d:       66 41 0f 6e c3          movd   %r11d,%xmm0
   11e12:       4c 8b 7c 24 f0          mov    -0x10(%rsp),%r15
   11e17:       66 41 0f 3a 22 d8 01    pinsrd $0x1,%r8d,%xmm3
   11e1e:       66 41 0f 3a 22 c1 01    pinsrd $0x1,%r9d,%xmm0
   11e25:       66 0f 6c c3             punpcklqdq %xmm3,%xmm0
   11e29:       66 0f fe c2             paddd  %xmm2,%xmm0
   11e2d:       66 0f 6e d2             movd   %edx,%xmm2
   11e31:       41 0f 11 07             movups %xmm0,(%r15)
--
   12322:       66 49 0f 7e ca          movq   %xmm1,%r10
   12327:       48 c1 c8 12             ror    $0x12,%rax
   1232b:       66 49 0f 3a 16 c9 01    pextrq $0x1,%xmm1,%r9
   12332:       48 89 74 24 f0          mov    %rsi,-0x10(%rsp)
   12337:       48 31 c2                xor    %rax,%rdx
   1233a:       4c 89 c0                mov    %r8,%rax
   1233d:       48 89 5c 24 f8          mov    %rbx,-0x8(%rsp)
   12342:       48 c1 c0 17             rol    $0x17,%rax
--
   162e6:       48 83 e7 f8             and    $0xfffffffffffffff8,%rdi
   162ea:       48 89 d1                mov    %rdx,%rcx
   162ed:       66 0f 38 1c c0          pabsb  %xmm0,%xmm0
   162f2:       31 c0                   xor    %eax,%eax
   162f4:       48 29 f9                sub    %rdi,%rcx
   162f7:       81 c1 08 01 00 00       add    $0x108,%ecx
   162fd:       c1 e9 03                shr    $0x3,%ecx
   16300:       f3 48 ab                rep stos %rax,(%rdi)
--
   18f84:       44 8b 57 5c             mov    0x5c(%rdi),%r10d
   18f88:       66 0f 7e cb             movd   %xmm1,%ebx
   18f8c:       66 0f 3a 16 4c 24 d8    pextrd $0x3,%xmm1,-0x28(%rsp)
   18f93:       03 
   18f94:       66 0f 3a 16 4c 24 d4    pextrd $0x2,%xmm1,-0x2c(%rsp)
   18f9b:       02 
   18f9c:       66 0f 3a 16 4c 24 d0    pextrd $0x1,%xmm1,-0x30(%rsp)
   18fa3:       01 
```

Offending instructions: `pinsrd`, `pextrq`, `pabsb`, etc.
