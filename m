From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchgha: init at 2.4.2
Date: Sun, 26 Oct 2025 15:19:43 +0000
Message-ID: <453872.rc2463874700@nixpkgs.nixlore.dev>
In-Reply-To: <453872.rc2462672478@nixpkgs.nixlore.dev>
References: <453872@nixpkgs.nixlore.dev> <453872.rc2462672478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453872#discussion_r2463874700
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watchgha/package.nix b/pkgs/by-name/wa/watchgha/package.nix
> @@ -0,0 +1,43 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchPypi,
> +}:
> +with python3Packages;

> This is definitely an abuse of with.

This is a common pattern among `buildPythonApplication` packages, e.g. see `pkgs/by-name/i3/i3pystatus/package.nix`. But I have nonetheless changed that, and applied a couple of the other minor changes you suggested — see the newly pushed version.

> I don't think rec should be used at any time.

Here I disagree: this is the usual way to express this situation, as illustrated by

```
% rg -l 'buildPythonApplication rec'|wc -l
1326
```

Even the nixpkgs python packaging docs suggest this pattern: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonapplication-function-buildpythonapplication-function
