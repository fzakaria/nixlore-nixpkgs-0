From: "DazWorrall" <DazWorrall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/cloud-images: add configFile hooks
Date: Tue, 07 Jul 2026 10:12:29 +0000
Message-ID: <534637.c4902651576@nixpkgs.nixlore.dev>
In-Reply-To: <534637@nixpkgs.nixlore.dev>
References: <534637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534637#issuecomment-4902651576
X-GitHub-Login: DazWorrall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phaer that would work for my use case - let's say adding `virtualisation.configFile` - but what about the existing GCP [option](https://github.com/NixOS/nixpkgs/blob/b1ef643f07c065ba63d723fc59d7188119403881/nixos/modules/virtualisation/google-compute-image.nix#L41-L50)? We can make it backwards compatible with something like:

```nix
configFile =
  if cfg.configFile == null
  then config.virtualisation.configFile # new option
  else cfg.configFile;
```

If you would prefer to deprecate it entirely I would need some help with that, not sure what the process is.
