From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pi-coding-agent: Skip version check and telemetry
Date: Mon, 29 Jun 2026 19:50:04 +0000
Message-ID: <536724.rc3494325472@nixpkgs.nixlore.dev>
In-Reply-To: <536724.patch.2fca2b080b82@nixpkgs.nixlore.dev>
References: <536724@nixpkgs.nixlore.dev> <536724.patch.2fca2b080b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536724#discussion_r3494325472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
> @@ -76,12 +76,16 @@ buildNpmPackage (finalAttrs: {
> [...]
> +    wrapProgram $out/bin/pi --prefix PATH : ${
> +      lib.makeBinPath [
> +        ripgrep
> +        fd
> +      ]
> +    } \
> +      --set PI_SKIP_VERSION_CHECK 1 \
> +      --set PI_TELEMETRY 0

```suggestion
      --set-default PI_SKIP_VERSION_CHECK 1 \
      --set-default PI_TELEMETRY 0
```
just in case someone wants to enable them :)
