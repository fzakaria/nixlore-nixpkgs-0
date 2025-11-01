From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] surge-XT: fix build; add build options, mrtnvgr to maintainers; no with lib; in meta
Date: Sat, 01 Nov 2025 16:32:57 +0000
Message-ID: <455919.rc2483787912@nixpkgs.nixlore.dev>
In-Reply-To: <455919.patch.67e64ebc5d7a@nixpkgs.nixlore.dev>
References: <455919@nixpkgs.nixlore.dev> <455919.patch.67e64ebc5d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455919#discussion_r2483787912
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
> @@ -66,11 +76,23 @@ stdenv.mkDerivation rec {
>      ]
>    );
>  
> -  # see https://github.com/NixOS/nixpkgs/pull/149487#issuecomment-991747333
> +  patches = [ ./clap-option.diff ];

Could you put this closer to `src`? It's a slightly personal preference of mine but I'm sure you'd agree that patches are closely tied to the source, so diffs to both of which usually come together. Also, to make the future diffs smaller:

```suggestion
  patches = [
    ./clap-option.diff
  ];
```
