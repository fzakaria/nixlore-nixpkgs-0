From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] but: init at 0.22.3
Date: Mon, 07 Sep 2026 23:53:18 +0000
Message-ID: <559701.rc3953223928@nixpkgs.nixlore.dev>
In-Reply-To: <559701.patch.d1cbcea1d619@nixpkgs.nixlore.dev>
References: <559701@nixpkgs.nixlore.dev> <559701.patch.d1cbcea1d619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559701#discussion_r3953223928
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/but/package.nix b/pkgs/by-name/bu/but/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    ];
> +  };
> +
> +  meta = {
> +    description = "GitButler CLI for virtual branches and stacked diffs";
> +    homepage = "https://gitbutler.com";
> +    changelog = "https://github.com/gitbutlerapp/gitbutler/releases/tag/release/${finalAttrs.version}";
> +    license = lib.licenses.fsl11Mit;

```suggestion
    license = 
      with lib.licenses;
      OR [
        fsl11Mit
        mit
      ];
```
Correct if I'm wrong, but it looks like this project has been out for 2+ years, so it can be distributed under the MIT license ([source](https://spdx.github.io/license-list-data/FSL-1.1-MIT.html)), which is important in this case because the FSL-1.1-MIT license is considered unfree, but MIT is free.
