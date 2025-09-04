From: "heitorPB" <heitorPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvpn
Date: Thu, 04 Sep 2025 13:08:08 +0000
Message-ID: <439299.c3253634237@nixpkgs.nixlore.dev>
In-Reply-To: <439299@nixpkgs.nixlore.dev>
References: <439299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439299#issuecomment-3253634237
X-GitHub-Login: heitorPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have these inputs:

```nix
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    impermanence.url = "github:nix-community/impermanence";
    chaotic.url = "github:chaotic-cx/nyx/nyxpkgs-unstable";

    update-systemd-resolved.url = "github:jonathanio/update-systemd-resolved";
    update-systemd-resolved.inputs.nixpkgs.follows = "nixpkgs"; # optional
    awsvpnclient.url = "github:ymatsiuk/awsvpnclient";
    awsvpnclient.inputs.nixpkgs.follows = "nixpkgs";
  };
```

And after a `nix flake update` I get these errors.
