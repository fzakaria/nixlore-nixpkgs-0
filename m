From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: add `ignoredCompletionPackages` option
Date: Tue, 10 Feb 2026 16:46:37 +0000
Message-ID: <488867.c3879279602@nixpkgs.nixlore.dev>
In-Reply-To: <488867@nixpkgs.nixlore.dev>
References: <488867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488867#issuecomment-3879279602
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to work:

```
  disabledModules = [ "programs/fish.nix" ];
  imports = [ /home/r/nixpkgs/fish-ignored-completions/nixos/modules/programs/fish.nix ];
  programs.fish.completionPackages = lib.subtractLists [
    config.system.build.manual.nixos-configuration-reference-manpage
  ] config.environment.systemPackages;
```

```
nix-repl> builtins.length config.programs.fish.completionPackages
336

nix-repl> builtins.length config.environment.systemPackages
337
```

And then after adding `programs.fish.completionPackages = [ pkgs.hello pkgs.hello-go ];` in another module:

```
nix-repl> builtins.length config.programs.fish.completionPackages 
338
```

Is there some case that I'm not considering here?

Edit: I guess I'm not considering other modules in nixpkgs wanting to add extra completion packages, and not just an end user.
