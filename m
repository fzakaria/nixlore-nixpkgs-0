From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calendula: init at 1.0.0
Date: Wed, 09 Dec 2026 14:29:59 +0000
Message-ID: <593849.c7554317683@nixpkgs.nixlore.dev>
In-Reply-To: <593849@nixpkgs.nixlore.dev>
References: <593849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593849#issuecomment-7554317683
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for packaging these! I've been running both on NixOS (calendula against Google Calendar, cardamum against Google People) and they work well.

One small thing in `postInstall`: the man pages and completions are generated straight into `$out/share/{man,completions}` and then `installManPage` / `installShellCompletion` copy them again into their standard locations, so every file ends up twice in the output (e.g. `share/man/calendula-event-list.1.gz` *and* `share/man/man1/calendula-event-list.1.gz`, plus a stray `share/completions/` with bash/elvish/fish/powershell/zsh files). Same in cardamum.

Generating them into a temporary directory in the build tree avoids that:

```nix
    ''
      install -Dm644 config.sample.toml "$out"/share/doc/calendula/config.sample.toml
      mkdir -p "$out"/share/schemas generated/{man,completions}
      ${exe} manual -d generated/man
      ${exe} completion -d generated/completions bash fish zsh
      ${exe} json-schema -d "$out"/share/schemas
    ''
    + lib.optionalString installManPages ''
      installManPage generated/man/*
    ''
    + lib.optionalString installShellCompletions ''
      installShellCompletion --cmd calendula \
        --bash generated/completions/calendula.bash \
        --fish generated/completions/calendula.fish \
        --zsh generated/completions/_calendula
    '';
```

With that, the output only has `share/man/man1/*`, `share/{bash-completion,fish,zsh}/…`, `share/doc` and `share/schemas`. I checked that `man calendula-event-list` resolves and that the zsh completion loads, and the `--bins` tests pass in the Linux sandbox without network.

(Elvish and PowerShell completions are dropped, since nothing installs them anyway; happy to keep them under `share/` if you prefer.)

Disclosure: I found and tested this with the help of Claude Code (Anthropic); I've reviewed the change and verified the build and outputs myself.
