From: "behrangsa" <behrangsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoxide: detected a possible configuration issue
Date: Sat, 06 Jun 2026 13:07:11 +0000
Message-ID: <528653.c4638714618@nixpkgs.nixlore.dev>
In-Reply-To: <528653@nixpkgs.nixlore.dev>
References: <528653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528653#issuecomment-4638714618
X-GitHub-Login: behrangsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you have to enable direnv, fzf, and starship too:

```nix
{
  programs.fish = {
    enable = true;

    vendor = {
      config.enable = true;
      completions.enable = true;
      functions.enable = true;
    };

    generateCompletions = true;

    shellInit = ''
      set -U fish_greeting "Hello, World!"
    '';
  };

  programs.starship = {
    enable = true;
  };

  programs.zoxide = {
    enable = true;
  };

  programs.direnv = {
    enable = true;
    silent = true;
    settings = {
      warn_timeout = "0s";
    };
  };
}
```
