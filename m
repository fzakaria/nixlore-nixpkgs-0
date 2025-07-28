From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.IPCShareable: init at 1.13
Date: Mon, 28 Jul 2025 14:19:39 +0000
Message-ID: <428933.rc2236692046@nixpkgs.nixlore.dev>
In-Reply-To: <428933.patch.c34907728305@nixpkgs.nixlore.dev>
References: <428933@nixpkgs.nixlore.dev> <428933.patch.c34907728305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428933#discussion_r2236692046
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -17830,6 +17830,35 @@ with self;
> [...]
> +    };
> +    # remove t/04-key.t pulling in Mock::Sub, it'd get skipped anyways.
> +    postPatch = ''
> +      rm t/04-key.t
> +    '';
> +    propagatedBuildInputs = [
> +      Carp
> +      IPCSysV

```suggestion
```

`Carp` and `IPC::SysV` are a part of the core modules included with `perl`, so you don't need to list these.
