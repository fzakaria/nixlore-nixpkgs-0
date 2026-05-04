From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet sdk_10_0_2xx: 10.0.202 -> 10.0.203
Date: Mon, 04 May 2026 16:47:39 +0000
Message-ID: <516265.c4372799325@nixpkgs.nixlore.dev>
In-Reply-To: <516265@nixpkgs.nixlore.dev>
References: <516265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516265#issuecomment-4372799325
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to replicate this and had slightly different results. (#516571).  I did:

```
nix-shell --pure ./maintainers/scripts/update.nix --argstr path dotnetCorePackages --argstr commit true
```

I also had a look at why auto updates are not working:

https://nixpkgs-update-logs.nix-community.org/dotnet-sdk_10/2026-04-27.log

> updateScript for dotnet-sdk_10 took longer than 30m and timed out. Other output: this derivation will be built:

This is annoying, but without changing how fetch-deps works for the VMR package, I think it will be difficult to get it under 30m
