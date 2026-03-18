From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-copilot-cli: 1.0.4 update broke the app entirely
Date: Wed, 18 Mar 2026 13:31:10 +0000
Message-ID: <500198.c4082591196@nixpkgs.nixlore.dev>
In-Reply-To: <500198@nixpkgs.nixlore.dev>
References: <500198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500198#issuecomment-4082591196
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This finally worked for me:
```nix
_: prev: {
  github-copilot-cli = prev.github-copilot-cli.overrideAttrs (_old: {
    postInstall = ''
      # Workaround for https://github.com/github/copilot-cli/issues/1446
      # wrapProgram renames the binary, but it checks its own name and breaks.
      # Use makeWrapper (no rename) instead, preserving the filename "copilot".
      mkdir -p $out/libexec
      mv $out/bin/copilot $out/libexec/copilot
      makeWrapper $out/libexec/copilot $out/bin/copilot \
        --argv0 copilot \
        --prefix PATH : ${prev.bashInteractive}/bin \
        --add-flags "--no-auto-update"
    '';
  });
}
```

I needed to add `pkgs.bashInteractive` since I'm on non-nixos machine, and generally use `nushell` as my shell of choice.
