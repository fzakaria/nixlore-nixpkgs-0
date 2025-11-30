From: "rafaelsgirao" <rafaelsgirao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitui (aarch64-darwin)
Date: Sun, 30 Nov 2025 15:49:30 +0000
Message-ID: <450861.c3592725335@nixpkgs.nixlore.dev>
In-Reply-To: <450861@nixpkgs.nixlore.dev>
References: <450861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450861#issuecomment-3592725335
X-GitHub-Login: rafaelsgirao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Appending the following to `postPatch` fixes the build:

If you're looking for an interim solution, using an overlay with the postPatch patch worked well enough for me:

```nix
_: _final: prev: {
  gitui = prev.gitui.overrideAttrs (attrs: {
    postPatch =
      attrs.postPatch
      + prev.lib.optionalString prev.stdenv.hostPlatform.isDarwin ''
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
  });
}
```
