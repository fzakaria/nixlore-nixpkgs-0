From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: Use sensible defaults so that the module does not fail when simply enabling it
Date: Sat, 27 Dec 2025 18:41:03 +0000
Message-ID: <445342.c3694151015@nixpkgs.nixlore.dev>
In-Reply-To: <445342@nixpkgs.nixlore.dev>
References: <445342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445342#issuecomment-3694151015
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How can I test the PR?

@jarppiko 

1. Copy the new `crowdsec.nix` somewhere to your dotfiles.
2. Add the following to your NixOS module:
```nix
{...}: {
    disabledModules = [ "services/security/crowdsec.nix" ];

  imports = [
    "./crowdsec.nix" # assuming you copy+pasted the new `crowdsec.nix` in the given directory
  ];

  config = {
    # it's show time!
    services.crowdsec.enable = true;
  };
}
```
3. Simply rebuild your config :)
