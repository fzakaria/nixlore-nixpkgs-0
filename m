From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-flakes: Accept URL-like flakerefs in nix.registry options
Date: Wed, 01 Jul 2026 13:23:01 +0000
Message-ID: <537397.c4855394461@nixpkgs.nixlore.dev>
In-Reply-To: <537397@nixpkgs.nixlore.dev>
References: <537397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537397#issuecomment-4855394461
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually tested that these work, by running `nixos-rebuild test` and checking `/etc/nix/registry.json`.

```nix
nix.registry.templates.to = {
  type = "path";
  path = ./flake-templates;
};
```
```nix
nix.registry.templates.to = ./flake-templates;
```
```nix
nix.registry.templates.to = "github:org/repo";
```
