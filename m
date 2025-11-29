From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimpPlugins.resynthesizer: 2.0.3 -> 3.0
Date: Sat, 29 Nov 2025 19:18:37 +0000
Message-ID: <466327.rc2573149893@nixpkgs.nixlore.dev>
In-Reply-To: <466327.rc2573118401@nixpkgs.nixlore.dev>
References: <466327@nixpkgs.nixlore.dev> <466327.rc2573118401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466327#discussion_r2573149893
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
> @@ -227,19 +227,22 @@ lib.makeScope pkgs.newScope (
> [...]
> -        sha256 = "1jwc8bhhm21xhrgw56nzbma6fwg59gc8anlmyns7jdiw83y0zx3j";
> +        tag = "v${version}";
> +        hash = "sha256-/Py5R1RxiftTR0z++mQzgTn/J9v4p8efuGZSfhe6FfA=";
>        };
>  
>        meta = {
> -        broken = gimp.majorVersion != "2.0";
> +        broken = !lib.versionAtLeast gimp.majorVersion "3";

```suggestion
        broken = lib.versionOlder gimp.version "3";
```
