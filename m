From: "eleinah" <eleinah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unpackerr: init module
Date: Mon, 01 Jun 2026 22:19:42 +0000
Message-ID: <509954.c4596958291@nixpkgs.nixlore.dev>
In-Reply-To: <509954@nixpkgs.nixlore.dev>
References: <509954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509954#issuecomment-4596958291
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @connor-grady I commited some changes, will merge with the main commit when deemed good.
>
> Check out my comments on your suggestions.
>
> On the `environmentFiles`, I think it should stay, as you mentioned, for extra flexibility.
>
> > let users just add environment files to the systemd service unit directly
>
> I am not that experienced with neither Nix nor writing systemd services, so I don't know that such a method exists. If it's a non-hacky and somewhat widely used tactic then I'm okay with replacing `environmentFiles` with this, as both are ways that don't depend on the underlying application.

I believe what @connor-grady means here (and please correct me if I'm mistaken), is that if `services.unpackerr.enable == true`, then `systemd.services.unpackerr` exists. [[file reference]](https://github.com/NixOS/nixpkgs/pull/509954/changes#diff-5dc625539df1d3e8b889bba00dd5de9c89e9e8bf745426cf8d7263633ed2bfa4R80)

With this, we can ignore the `environmentFiles` option entirely by declaring `systemd.services.unpackerr.serviceConfig.EnvironmentFile`. [[options reference]](https://search.nixos.org/options?channel=unstable&query=systemd.services.%3Cname%3E.serviceConfig#show=option%253Asystemd.services.%253Cname%253E.serviceConfig) Take these two examples:
```nix
{ config, lib, pkgs, ...}:
{
  services.unpackerr = {
    enable = true;
    environmentFiles = [
      "/path/to/env/file1"
      "/path/to/env/file2"
    ];
    settings = {
      ...
    };
  };
}
```
```nix
{ config, lib, pkgs, ...}:
{
  services.unpackerr = {
    enable = true;
    settings = {
      ...
    };
  };
  
  systemd.services.unpackerr.serviceConfig.EnvironmentFile = [
    "/path/to/env/file1"
    "/path/to/env/file2"
  ];
}
```
These both accomplish the same thing.

In my opinion, this could go either way since it's minute. I was also creating and using an `environmentFiles` option when I created a module for this in my own repo a while back, since I was unaware of the `filepath:` format; I personally like using the included `filepath:` format in the `settings` option over declaring `environmentFiles` now that I'm aware of it.
