From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: run the pytest suite as a NixOS VM test
Date: Fri, 02 Oct 2026 20:47:33 +0000
Message-ID: <567691.rc4169704595@nixpkgs.nixlore.dev>
In-Reply-To: <567691.patch.2151ee2fcb1d@nixpkgs.nixlore.dev>
References: <567691@nixpkgs.nixlore.dev> <567691.patch.2151ee2fcb1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567691#discussion_r4169704595
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/buildstream.nix b/nixos/tests/buildstream.nix
> @@ -0,0 +1,78 @@
> [...]
> +    { pkgs, ... }:
> +    {
> +      # buildbox-casd finds `buildbox-fuse` on PATH and defaults to real
> +      # FUSE-based staging, which needs `/dev/fuse` and a working mount
> +      # path that the Nix build sandbox can't provide. Running here as a
> +      # VM test instead exercises the real FUSE-backed path, rather than
> +      # forcing the hardlink/copy stager.
> +      programs.fuse.enable = true;

```suggestion
```

Only useful if you are calling the `fusermount` executable, unused here.
