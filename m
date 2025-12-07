From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: relax disallowedRequisites to disallowedReferences to fix cuda build
Date: Sun, 07 Dec 2025 15:54:53 +0000
Message-ID: <457391.c3622359217@nixpkgs.nixlore.dev>
In-Reply-To: <457391@nixpkgs.nixlore.dev>
References: <457391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457391#issuecomment-3622359217
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a regular NixOS 25.05 (soon 25.11) user who's just trying to get `nixos-rebuild` to work again with Firefox enabled on a gaming desktop, what's the suggested action to resolve this issue?
> 
> Found this PR by Googling.

The easiest would be to switch to `nixos-25.11`, where the problem is fixed.
If you really have to remain on `nixos-25.05`, you can use:
```nix
programs.firefox = {
  package = pkgs.firefox.overrideAttrs { disallowedRequisites = [ ]; };
};
```
or if you don't use the `programs.firefox` module:
```nix
environment.systemPackages = [
  (pkgs.firefox.overrideAttrs { disallowedRequisites = [ ]; })
];
```
