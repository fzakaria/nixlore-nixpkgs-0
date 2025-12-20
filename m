From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] barlow: move 404ing src to github
Date: Sat, 20 Dec 2025 17:10:43 +0000
Message-ID: <472748.rc2637227362@nixpkgs.nixlore.dev>
In-Reply-To: <472748.patch.a0a837c08d88@nixpkgs.nixlore.dev>
References: <472748@nixpkgs.nixlore.dev> <472748.patch.a0a837c08d88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472748#discussion_r2637227362
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/barlow/package.nix b/pkgs/by-name/ba/barlow/package.nix
> @@ -1,17 +1,18 @@
> [...]
> -    url = "https://tribby.com/fonts/barlow/download/barlow-${version}.zip";
> -    stripRoot = false;
> -    hash = "sha256-aHAGPEgBkH41r7HR0D74OGCa7ta7Uo8Mgq4YVtYOwU8=";
> +  src = fetchFromGitHub {
> +    owner = "jpt";
> +    repo = "barlow";
> +    rev = "v${version}";
> +    hash = "sha256-PLQxhOwEFlKMlAPY4E4gZCSq3quKRvS3ECUS+KuRzEU=";

This is still 404, they named the release `v1.422` but the git tag is just `1.422`.
Nit: rev -> tag

```suggestion
    tag = version;
    hash = "sha256-FG68o6qN/296RhSNDHFXYXbkhlXSZJgGhVjzlJqsksY=";
```
