From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimPlugins.octo-nvim
Date: Sat, 27 Dec 2025 10:56:32 +0000
Message-ID: <450686.c3693903062@nixpkgs.nixlore.dev>
In-Reply-To: <450686@nixpkgs.nixlore.dev>
References: <450686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450686#issuecomment-3693903062
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi there! I'm encountering the same issue when trying to build `octo-nvim` in a Nixvim config using:
> 
>     extraPlugins = [
>       pkgs.vimPlugins.img-clip-nvim
>       (pkgs.vimUtils.buildVimPlugin {
>         name = "octo-nvim";
>         src = pkgs.fetchFromGitHub {
>           owner = "pwntester";
>           repo = "octo.nvim";
>           rev = "master";
>           hash = "sha256-qltSM2lQkDTtMGzjfm5cquS9fFwrRqkv1PTtZrdBtLA=";
>         };
>       })
>     ];

@xamcost You have a master as your rev which can change, so it's hash will be different each time it is fetched. If nix finds a src with a hash in the nix store (because once you downloaded it and built your config), it won't fetch it next time you build your config and use the outdated old master branch. You WILL encounter a build failure if that store path is removed (eg. by garbage collecting or building your nixvim config on a new machine that doesn't have octo-nvim downloaded, because the new master branch will be fetched which will have a different hash.

You should either pin it to a specific rev (`git rev-parse master` in octo-nvim repo) or add it as a flake input:

```nix
# flake.nix
{
  inputs.octo-nvim = {
    url = "github:pwntester/octo.nvim";
    flake = false;
  };

  # other inputs and output
}
```

And in your config reference to that flake input:
```nix
     extraPlugins = [
       pkgs.vimPlugins.img-clip-nvim
       (pkgs.vimUtils.buildVimPlugin {
         name = "octo-nvim";
         src = octo-nvim;
       })
     ];
```

Now you can update this safely like your nixpkgs input. Let me know if you need more help :)
