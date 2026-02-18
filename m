From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prettier: 3.6.2 -. 3.8.1
Date: Wed, 18 Feb 2026 23:46:37 +0000
Message-ID: <490347.c3923861783@nixpkgs.nixlore.dev>
In-Reply-To: <490347@nixpkgs.nixlore.dev>
References: <490347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490347#issuecomment-3923861783
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know how any of the Yarn tools work?

Nope, not really

I tried to make things work with Yarn a few months back, hit some speedbumps plus other things away from screens happened, and haven't had a kick in the rear to take another crack at it x-)

## Edits / Updates

### 2026-03-22 00:16 UTC

Seems some-when between `18b6930a2c7d6ed67c5c8c7cdf055e4e6d457a38` (when things almost worked for me), and testing this PR some things will be busted for prettier plugins

```
       error: attribute 'pname' missing
       at /home/s0ands0/git/hub/NixOS/nixpkgs/wt/prettier-upgrade/pkgs/by-name/pr/prettier/package.nix:106:57:
          105|     let
          106|       pluginDir = "${plugin.outPath}/lib/node_modules/${plugin.pname}";
             |                                                         ^
          107|
       Did you mean name?
```

> `home-manager/programs/vim/default.nix` (snippet of madness)

```nix
{
  lib,
  config,
  ...
}:
let
  git-prettier-plugins-official = import /home/s0ands0/git/hub/NixOS/nixpkgs/wt/prettier-plugins-official { };

  git-prettier-upgrade = import /home/s0ands0/git/hub/NixOS/nixpkgs/wt/prettier-upgrade { };

  prettierCustomized = git-prettier-upgrade.pkgs.prettier.override {
    plugins = [
      prettier-plugin-php
      prettier-plugin-pug
      prettier-plugin-ruby
      prettier-plugin-xml
    ];
  };
in
{
  config.programs.vim = {
    enable = true;
    extraConfig = ''
      autocmd FileType css,scss let b:prettier_exec_cmd = "prettier-stylelint"
      let g:prettier#exec_cmd_path = "${lib.getExe prettierCustomized}"
    '';
  };
}
```

Likely this is more a "me" issue, and/or skill issue on my part, than something that should block merging here
