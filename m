From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: authentication and private repositories
Date: Tue, 14 Sep 2021 22:14:54 +0000
Message-ID: <30723.c919550672@nixpkgs.nixlore.dev>
In-Reply-To: <30723@nixpkgs.nixlore.dev>
References: <30723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30723#issuecomment-919550672
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue. I normally use `skopeo login` to authenticate with our internal registry which creates `~/.docker/config.json`. That file is later used by subsequent skopeo commands. The issue is dockerTools unset HOME. See for instance https://discourse.nixos.org/t/passing-credentials-to-nix-prefetch-docker/9873 where I describe my workaround. I basically unwrap the nix-prefetch-docker script, use it to download the image into the nix store, and then run my nix-buid commands. 

```sh
nix-env -iA nixpkgs.jq
nix-env -iA nixpkgs.nix-prefetch-docker

npd=$(cat `which nix-prefetch-docker` | awk '/exec/ {print $4}')

eval $npd my.registry.com/myimage --image-tag latest

nix-build...
```

I think dockerTools should have a way to pass the credentials to either `~/.docker/config.json` created in some appropriate location or `--creds` option in all skopeo calls.
