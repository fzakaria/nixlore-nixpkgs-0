From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.11 -> 1.3.13
Date: Fri, 08 May 2026 09:53:50 +0000
Message-ID: <508770.c4405477243@nixpkgs.nixlore.dev>
In-Reply-To: <508770@nixpkgs.nixlore.dev>
References: <508770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508770#issuecomment-4405477243
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used AI to look into this issue and this was the conclusion:

```
Root cause: bun 1.3.12's new ELF section approach broke the BSS mapping in the compiled binary.
The sequence:
1. bun 1.3.12 changed bun build --compile to embed the app bundle as a real ELF PT_LOAD section (.bun) instead of reading from /proc/self/exe. The .bun section is placed at VMA 0x6511000 — higher than the data+BSS segment.
2. The Linux kernel's ELF loader (load_elf_binary in fs/binfmt_elf.c) computes the BSS region as a single contiguous range using the maximum p_vaddr + p_memsz across all PT_LOAD segments. With .bun dominating at 0xa7a8000, the kernel calls set_brk(0xa7a8000, 0xa7a8000, ...) — which is a no-op since start == end.
3. The data segment's BSS (0x6427000–0x6511000, ~11MB) is never mapped. The kernel only file-mapped 0x6390000–0x6427000.
4. The dynamic linker (_dl_relocate_object_no_relro) tries to apply relocations to pointer slots in the BSS, hits the unmapped page at 0x6510e40, and crashes with SIGSEGV SEGV_MAPERR.
bun 1.3.13 fixed one symptom on NixOS (interpreter path rewrite), but the underlying BSS mapping issue remains — and it manifests here on WSL2.
The fix options:
1. Proper fix (upstream bun): The .bun PT_LOAD segment needs to be placed at a VMA lower than the data+BSS segment, or the kernel ELF loader needs to be taught to handle multiple BSS regions. This is a bun bug to report.
2. Workaround in nixpkgs: Pin bun to 1.3.11 for the opencode build using the corrected overlay from my earlier response — that way bun build --compile uses the old /proc/self/exe approach, which doesn't add the extra PT_LOAD and doesn't corrupt the BSS layout.
3. Post-build binary patch: After building, use patchelf or a custom script to reorder the PT_LOAD segments so .bun comes last, letting the kernel properly map the data segment's BSS. But this is fragile.
The overlay downgrade to bun 1.3.11 is the most practical fix for nixpkgs right now, and the bun issue should be reported upstream.
```

I currently use the following override:
```
(final: prev: {
  opencode = prev.opencode.override {
    bun = prev.bun.overrideAttrs (
      old:
      let
        version = "1.3.11";
        sources = {
          "aarch64-darwin" = final.fetchurl {
            url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-darwin-aarch64.zip";
            hash = "sha256-b1o0Z+2crsR5W/eM1HZQfZ+HDH1XuGyUX8szgSZ3L/w=";
          };
          "aarch64-linux" = final.fetchurl {
            url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-linux-aarch64.zip";
            hash = "sha256-0TlE2hKlPsx0v2pyC9HQTEVVwDjf5CI2U1anvkdpH98=";
          };
          "x86_64-darwin" = final.fetchurl {
            url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-darwin-x64-baseline.zip";
            hash = "sha256-+2c5sIv1RVDtqnyCTNWy3KRbagav70CEQwh6YxBfb40=";
          };
          "x86_64-linux" = final.fetchurl {
            url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-linux-x64.zip";
            hash = "sha256-hhG6k1r4hvBabzh0ChUWAybBXl1dB63vlmEwtEk2B+0=";
          };
        };
      in
      {
        inherit version;
        src = sources.${final.stdenvNoCC.hostPlatform.system};
        passthru = old.passthru // {
          inherit sources;
        };
      }
    );
  };
})
```
