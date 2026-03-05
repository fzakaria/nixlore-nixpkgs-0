From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra, ghidra-bin: add updateScript
Date: Thu, 05 Mar 2026 20:31:58 +0000
Message-ID: <450105.rc2892151901@nixpkgs.nixlore.dev>
In-Reply-To: <450105@nixpkgs.nixlore.dev>
References: <450105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450105#discussion_r2892151901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
> @@ -72,6 +78,30 @@ stdenv.mkDerivation rec {
> [...]
> +        jq
> +        gnused
> +        nix-update
> +      ];
> +
> +      text = ''
> +        IFS=$'\n' read -d ''' -r version versiondate < <( \
> +          curl 'https://api.github.com/repos/NationalSecurityAgency/ghidra/releases?per_page=1' | \

```suggestion
          curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} 'https://api.github.com/repos/NationalSecurityAgency/ghidra/releases?per_page=1' | \
```
