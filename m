From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ob-xf: init at 1.0.3
Date: Mon, 16 Mar 2026 12:50:55 +0000
Message-ID: <500286.rc2940181205@nixpkgs.nixlore.dev>
In-Reply-To: <500286.patch.51a87105129d@nixpkgs.nixlore.dev>
References: <500286@nixpkgs.nixlore.dev> <500286.patch.51a87105129d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500286#discussion_r2940181205
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/ob-xf/package.nix b/pkgs/by-name/ob/ob-xf/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  env.NIX_LDFLAGS = toString [
> +    "-lX11"
> +    "-lXext"
> +    "-lXcursor"
> +    "-lXinerama"
> +    "-lXrandr"
> +  ];
> +  installPhase = ''

Only `X11` is sufficient here

```suggestion
  # JUCE dlopen's x11 at runtime, crashes without it
  env.NIX_LDFLAGS = "-lX11";
  
  installPhase = ''
```
