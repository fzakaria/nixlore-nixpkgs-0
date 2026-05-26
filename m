From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: refactor substituters options
Date: Tue, 26 May 2026 16:40:06 +0000
Message-ID: <492722.rc3305376647@nixpkgs.nixlore.dev>
In-Reply-To: <492722.patch.6bb01e9a0cae@nixpkgs.nixlore.dev>
References: <492722@nixpkgs.nixlore.dev> <492722.patch.6bb01e9a0cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722#discussion_r3305376647
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -141,17 +141,16 @@ in
>      substituters = {
>        urls = lib.mkOption {
>          type = with lib.types; listOf str;
> -        default = [
> +        # defaults are set in `config` for consistent priority
> +        default = lib.warn "nope (url)" [ ]; # WIP
> +        defaultText = [

Maybe it is better to explicitly mention that the "default" value of "ci" and "bordeaux" will be merged with user-provided value?  Since normally user-provided list will discard the default list.

We can mention that in `defaultText` using `lib.literalMD`.

If we do not add `default = [ ]`, we can mention that in `description`.
