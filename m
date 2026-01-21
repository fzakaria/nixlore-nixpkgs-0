From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: expose factory reset functionality and add repart test case
Date: Wed, 21 Jan 2026 16:15:04 +0000
Message-ID: <481696.rc2713301995@nixpkgs.nixlore.dev>
In-Reply-To: <481696.rc2713158797@nixpkgs.nixlore.dev>
References: <481696@nixpkgs.nixlore.dev> <481696.rc2713158797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481696#discussion_r2713301995
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-repart.nix b/nixos/tests/systemd-repart.nix
> @@ -277,4 +277,104 @@ in
> [...]
> +
> +    testScript =
> +      { nodes, ... }:
> +      # python
> +      ''
> +        ${useDiskImage {
> +          inherit (nodes) machine;
> +          sizeDiff = "+64M";

it's extra space for the state partition that is created at first boot with repart for this test, see the `repart.partitions` in the node config
