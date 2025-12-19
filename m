From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: remove the unexpected key bindings
Date: Fri, 19 Dec 2025 22:10:04 +0000
Message-ID: <467061.c3676821478@nixpkgs.nixlore.dev>
In-Reply-To: <467061@nixpkgs.nixlore.dev>
References: <467061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467061#issuecomment-3676821478
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this _also_ dropped registering the widgets in ZSH, was that intentional? 

```
❯ nix run nixpkgs/ee09932cedcef15aaf476f9343d1dea2cb77e261#television -- --version
television 0.13.10

❯ nix run nixpkgs/ee09932cedcef15aaf476f9343d1dea2cb77e261#television -- init zsh | rg 'zle -N|bindkey'
zle -N tv-smart-autocomplete _tv_smart_autocomplete
zle -N tv-shell-history _tv_shell_history
bindkey '^T' tv-smart-autocomplete
bindkey '^R' tv-shell-history
```

```
❯ nix run nixpkgs/677fbe97984e7af3175b6c121f3c39ee5c8d62c9#television -- --version
television 0.13.12

❯ nix run nixpkgs/677fbe97984e7af3175b6c121f3c39ee5c8d62c9#television -- init zsh | rg 'zle -N|bindkey'

```

I had to add all this to my `initContent` to restore CTRL+R and such:
```
        zle -N tv-smart-autocomplete _tv_smart_autocomplete
        zle -N tv-shell-history _tv_shell_history
        bindkey '^T' tv-smart-autocomplete
        bindkey '^R' tv-shell-history
```
