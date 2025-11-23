From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monkeysAudio: 11.86 -> 11.87
Date: Sun, 23 Nov 2025 15:07:13 +0000
Message-ID: <464274.rc2554138372@nixpkgs.nixlore.dev>
In-Reply-To: <464274.patch.a22cb31c9f40@nixpkgs.nixlore.dev>
References: <464274@nixpkgs.nixlore.dev> <464274.patch.a22cb31c9f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464274#discussion_r2554138372
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monkeysAudio/package.nix b/pkgs/by-name/mo/monkeysAudio/package.nix
> @@ -6,12 +6,19 @@
> [...]
>    pname = "monkeys-audio";
>  
>    src = fetchzip {
> -    url = "https://monkeysaudio.com/files/MAC_${builtins.concatStringsSep "" (lib.strings.splitString "." finalAttrs.version)}_SDK.zip";
> -    hash = "sha256-YFw8TC38Nmdy37Bzo6p43+Ykt9fmvtAcJmZubsFqJHE=";
> +    urls =
> +      let
> +        fileName = "MAC_${lib.concatStringsSep "" (lib.splitString "." finalAttrs.version)}_SDK.zip";

It'd be nicer I think to use the `url` here, and use it for the web.archive.org link to.
