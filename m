From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/{k3s,rke2}: merge & cleanup
Date: Thu, 11 Dec 2025 21:23:11 +0000
Message-ID: <469788.c3643837483@nixpkgs.nixlore.dev>
In-Reply-To: <469788@nixpkgs.nixlore.dev>
References: <469788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469788#issuecomment-3643837483
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the change of test exposure, what is your use-case to run all tests for all versions?

@rorosen Mostly PRs like #465396, though now that you're a committer those will probably be less common. I loosely based the `handleTest -> runTest` conversion off the wireguard tests, which also use a similar structure:

```nix
nix-repl> builtins.attrNames nixosTests.wireguard
[
  "wireguard-amneziawg-linux-6_12"
  "wireguard-amneziawg-linux-latest"
  "wireguard-amneziawg-quick-linux-6_12"
  "wireguard-amneziawg-quick-linux-latest"
  "wireguard-basic-linux-6_12"
  "wireguard-basic-linux-latest"
  "wireguard-dynamic-refresh-linux-6_12"
  "wireguard-dynamic-refresh-linux-latest"
  "wireguard-dynamic-refresh-networkd-linux-6_12"
  "wireguard-dynamic-refresh-networkd-linux-latest"
  "wireguard-generated-linux-6_12"
  "wireguard-generated-linux-latest"
  "wireguard-namespaces-linux-6_12"
  "wireguard-namespaces-linux-latest"
  "wireguard-networkd-linux-6_12"
  "wireguard-networkd-linux-latest"
  "wireguard-wg-quick-linux-6_12"
  "wireguard-wg-quick-linux-latest"
  "wireguard-wg-quick-nftables-linux-6_12"
  "wireguard-wg-quick-nftables-linux-latest"
]
```

> > I'd also like to help with K3s maintenance going forward
> 
> Happy to hear that. The header in `team-list.nix` says you should ping one of the team maintainers, if you want to be added.
> 
> ```
> nix eval -f lib teams.k3s.githubMaintainers --json | jq
> ```
> 
> I suggest you open a PR that adds you to the k3s team in `maintainers/github-teams.json` and ping the team maintainers in the PR.

Thanks, somehow I skipped that comment in `team-list.nix`.

> You may also consider adding yourself as a RKE2 maintainer, if you like to.

Already did that in the previous PR, but thanks for the offer :)
https://github.com/NixOS/nixpkgs/blob/24a49010de81ec3dd95c77942707f04b5bdab665/pkgs/applications/networking/cluster/rke2/builder.nix#L159-L160
