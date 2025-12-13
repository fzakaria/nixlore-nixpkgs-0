From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/traefik: plugin support
Date: Sat, 13 Dec 2025 17:17:46 +0000
Message-ID: <436807.c3649634751@nixpkgs.nixlore.dev>
In-Reply-To: <436807@nixpkgs.nixlore.dev>
References: <436807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436807#issuecomment-3649634751
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm willing to give this a go, but how do I do that? I know enough Nix to mix and match stable and unstable flakes in the same installation. I'm pretty sure I can do the same with this branch. How do I use the NixOS module version that's in this branch though. Sorry if that's off-topic for here.

you have 2 options (that i know of)

1. Rebuild your whole system locally: Checkout the [branch](https://github.com/NixOS/nixpkgs/pull/437073) in your local nixpkgs repo, add the config as specified and `nixos-rebuild switch --override-input nixpkgs /path/to/your/local/clone/nixpkgs`
2. Import the single service: Rename the module to something other than traefik and import it into your `configuration.nix`

i would recommend option 1, but beware that some services dont support downgrading versions. If anyone has better ways i'm interested too :)
