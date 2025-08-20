From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] workflows: use cachix consistently
Date: Wed, 20 Aug 2025 15:16:12 +0000
Message-ID: <435294.rc2288508729@nixpkgs.nixlore.dev>
In-Reply-To: <435294.patch.4d996cfb2f82@nixpkgs.nixlore.dev>
References: <435294@nixpkgs.nixlore.dev> <435294.patch.4d996cfb2f82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435294#discussion_r2288508729
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/nixpkgs-vet.nix b/ci/nixpkgs-vet.nix
> @@ -16,6 +16,9 @@ let
>        fileset = (gitTracked path);
>        root = path;
>      };
> +
> +  base' = filtered base;
> +  head' = filtered head;

Nice!

Is it worth naming these more explicitly, e.g:

```suggestion
  filteredBase = filtered base;
  filteredHead = filtered head;
```

```suggestion
  baseFiltered = filtered base;
  headFiltered = filtered head;
```

?
