From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patreon-dl: init at 3.3.1
Date: Fri, 17 Oct 2025 20:28:02 +0000
Message-ID: <453013.rc2441164431@nixpkgs.nixlore.dev>
In-Reply-To: <453013.patch.a0ef726d24e5@nixpkgs.nixlore.dev>
References: <453013@nixpkgs.nixlore.dev> <453013.patch.a0ef726d24e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453013#discussion_r2441164431
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/patreon-dl/package.nix b/pkgs/by-name/pa/patreon-dl/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    hash = "sha256-9mBaQX51T41UW+RM3KXaof6AtnNmszBsOLcbLyvFtI0=";
> +  };
> +  PUPPETEER_SKIP_DOWNLOAD = "true";
> +  npmDepsHash = "sha256-o4H6B8JqmB8J3JJ3Rjg0wNxWoCkmwxyC+Ork+DtBxXQ=";
> +  postFixup = ''
> +    for f in $out/bin/*
> +    do
> +      wrapProgram $out/bin/patreon-dl ${wrapperArgs}

```suggestion
      wrapProgram $out/bin/"$f" ${wrapperArgs}
```
