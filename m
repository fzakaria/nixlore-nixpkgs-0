From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kitsas: 5.9 -> 5.11.1, modernize
Date: Sat, 14 Feb 2026 00:23:09 +0000
Message-ID: <473836.rc2806644159@nixpkgs.nixlore.dev>
In-Reply-To: <473836.patch.21131714b142@nixpkgs.nixlore.dev>
References: <473836@nixpkgs.nixlore.dev> <473836.patch.21131714b142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473836#discussion_r2806644159
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kitsas/package.nix b/pkgs/by-name/ki/kitsas/package.nix
> @@ -62,11 +57,12 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>  
>    meta = {
> -    homepage = "https://github.com/artoh/kitupiikki";
> +    changelog = "https://github.com/artoh/kitupiikki/releases/tag/v.${finalAttrs.version}";

Current one is 404 because of the extra `.` after `v`. Can you move this commit after the `rev` -> `tag` change then:
```suggestion
    changelog = "https://github.com/artoh/kitupiikki/releases/tag/${finalAttrs.src.tag}";
```
