From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatterino: fix git commit display
Date: Tue, 26 Aug 2025 15:18:09 +0000
Message-ID: <435434.rc2301342549@nixpkgs.nixlore.dev>
In-Reply-To: <435434.patch.5ef43d325a38@nixpkgs.nixlore.dev>
References: <435434@nixpkgs.nixlore.dev> <435434.patch.5ef43d325a38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435434#discussion_r2301342549
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatterino7/package.nix b/pkgs/by-name/ch/chatterino7/package.nix
> @@ -17,8 +17,13 @@
> [...]
>          tag = "v${finalAttrs.version}";
> -        hash = "sha256-KrAr3DcQDjb+LP+vIf0qLSSgII0m5rNwhncLNHlLaC8=";
> +        hash = "sha256-izkcHvWNZO9oeEt/n6Y/q8NJ7WuMYEntdAnRt6dZy7g=";
>          fetchSubmodules = true;
> +        leaveDotGit = true;
> +        postFetch = ''
> +          git -C $out rev-parse --short HEAD > $out/GIT_HASH
> +          rm -rf $out/.git

```suggestion
          find "$out" -name .git -print0 | xargs -0 rm -rf
```
