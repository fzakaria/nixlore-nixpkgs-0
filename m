From: "LoganWalls" <LoganWalls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitui (aarch64-darwin)
Date: Tue, 21 Oct 2025 21:59:15 +0000
Message-ID: <450861.c3429716604@nixpkgs.nixlore.dev>
In-Reply-To: <450861@nixpkgs.nixlore.dev>
References: <450861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450861#issuecomment-3429716604
X-GitHub-Login: LoganWalls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appending the following to `postPatch` fixes the build:
```nix
 lib.optionalString stdenv.hostPlatform.isDarwin ''
        # Patch the sha1-asm dependency for aarch64-darwin. The GNU-style
        # relocation specifiers (#:lo12:...@PAGEOFF) are not supported by the
        # macOS assembler. We replace the single complex `ldr` instruction with
        # a standard two-instruction sequence: `add` to calculate the full
        # address using the @PAGEOFF relocation, and then a simple `ldr`.
        local asm_file="../gitui-0.27.0-vendor/sha1-asm-0.5.3/src/aarch64_apple.S"
        substituteInPlace "$asm_file" \
          --replace-fail $'\tldr\tq4, [x1, #:lo12:.K0@PAGEOFF]' $'\tadd\tx1, x1, .K0@PAGEOFF\n\tldr\tq4, [x1]'
        substituteInPlace "$asm_file" \
          --replace-fail $'\tldr\tq4, [x1, #:lo12:.K1@PAGEOFF]' $'\tadd\tx1, x1, .K1@PAGEOFF\n\tldr\tq4, [x1]'
        substituteInPlace "$asm_file" \
          --replace-fail $'\tldr\tq4, [x1, #:lo12:.K2@PAGEOFF]' $'\tadd\tx1, x1, .K2@PAGEOFF\n\tldr\tq4, [x1]'
        substituteInPlace "$asm_file" \
          --replace-fail $'\tldr\tq4, [x1, #:lo12:.K3@PAGEOFF]' $'\tadd\tx1, x1, .K3@PAGEOFF\n\tldr\tq4, [x1]'
      '';
```
It passes the check phase too, which is a good sign.

However, I arrived at this solution using my very limited knowledge and some LLM help, so I'm not comfortable suggesting it as an official solution / PR until someone with more relevant knowledge can verify it. (Especially since patching ASM instructions feels incredibly risky).
