From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-{devedition,beta}-unwrapped: 146.0b9 -> 147.0b9
Date: Sat, 10 Jan 2026 00:05:02 +0000
Message-ID: <478573.rc2677979817@nixpkgs.nixlore.dev>
In-Reply-To: <478573.patch.2eb8cbeb7841@nixpkgs.nixlore.dev>
References: <478573@nixpkgs.nixlore.dev> <478573.patch.2eb8cbeb7841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478573#discussion_r2677979817
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
> @@ -581,7 +582,16 @@ buildStdenv.mkDerivation {
> [...]
> +      if (lib.versionAtLeast version "147") then
> +        icu78
> +      else if (lib.versionAtLeast version "138") then
> +        icu77
> +      else
> +        icu73
> +    )
> +  ]

```suggestion
  ++ [ (if (lib.versionAtLeast version "147") then icu78 else icu77) ]
```
