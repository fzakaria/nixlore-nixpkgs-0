From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: run the pytest suite as a NixOS VM test
Date: Fri, 02 Oct 2026 22:18:28 +0000
Message-ID: <567691.rc4170282534@nixpkgs.nixlore.dev>
In-Reply-To: <567691.patch.2151ee2fcb1d@nixpkgs.nixlore.dev>
References: <567691@nixpkgs.nixlore.dev> <567691.patch.2151ee2fcb1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567691#discussion_r4170282534
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/buildstream.nix b/nixos/tests/buildstream.nix
> @@ -0,0 +1,78 @@
> [...]
> +      programs.fuse.enable = true;
> +
> +      # The default "auto" diskSize only sizes the root filesystem to fit
> +      # the system closure, with no scratch space; the suite builds real
> +      # CAS/cache artifacts under pytest's basetemp (`./tmp`, per
> +      # setup.cfg) for hundreds of parametrized cases, which exhausts that
> +      # in a few minutes (`OSError: could not create numbered dir`).
> +      virtualisation.diskSize = 32768;

```suggestion
      virtualisation.diskSize = 16 * 1024;
```

32G is a bit too much.
