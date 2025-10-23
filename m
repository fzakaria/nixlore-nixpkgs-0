From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netlify-cli: 19.0.2 -> 23.9.2
Date: Thu, 23 Oct 2025 17:17:59 +0000
Message-ID: <454891.rc2456211992@nixpkgs.nixlore.dev>
In-Reply-To: <454891.patch.d9ab87629358@nixpkgs.nixlore.dev>
References: <454891@nixpkgs.nixlore.dev> <454891.patch.d9ab87629358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454891#discussion_r2456211992
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netlify-cli/package.nix b/pkgs/by-name/ne/netlify-cli/package.nix
> @@ -11,16 +11,22 @@
> [...]
>    };
>  
> -  npmDepsHash = "sha256-3C+tTqLJCm48pAbQMiIq2SsHmb4bcCaf3IU/cTeR5BA=";
> +  # Prevent postinstall script from running before package is built
> +  # See https://github.com/netlify/cli/blob/v23.9.2/scripts/postinstall.js#L70
> +  postPatch = ''
> +    touch .git
> +  '';

Interesting. It seems that `postInstall` is **not** triggered at a later time
It would installs completions
https://github.com/netlify/cli/blob/25fab29396c2b38e9fe6466a10a75dcfcd48b99e/scripts/postinstall.js#L18

- I don't see completion related files
- I don't see those log lines appear in the nix build log

```suggestion
  # Prevent postinstall script from running before package is built
  # See https://github.com/netlify/cli/blob/v23.9.2/scripts/postinstall.js#L70
  # This currently breaks completions: https://github.com/NixOS/nixpkgs/issues/455005
  postPatch = ''
    touch .git
  '';
```
