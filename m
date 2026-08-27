From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A new option for zsh compinit
Date: Thu, 27 Aug 2026 05:30:10 +0000
Message-ID: <556921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556921
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/4b6a3304e2b148b8d569307660b42b0fa3924cef/nixos/modules/programs/zsh/zsh.nix#L268

```nix
      ${lib.optionalString cfg.enableGlobalCompInit ''
        # Enable autocompletion.
        autoload -U compinit && compinit
      ''}
```

By default, compinit will create ~/.zcompdump .
Can we create a new option for dump path? such as:

```zsh
compinit -d ${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump
```

or

```zsh
compinit -D
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/556921
