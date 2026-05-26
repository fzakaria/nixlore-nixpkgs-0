From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: refactor substituters options
Date: Tue, 26 May 2026 18:20:56 +0000
Message-ID: <492722.rc3305950346@nixpkgs.nixlore.dev>
In-Reply-To: <492722.rc3297080038@nixpkgs.nixlore.dev>
References: <492722@nixpkgs.nixlore.dev> <492722.rc3297080038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722#discussion_r3305950346
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -141,17 +141,15 @@ in
> [...]
>        urls = lib.mkOption {
>          type = with lib.types; listOf str;
> -        default = [
> +        # defaults are set in `config` for consistent priority
> +        defaultText = [
>            "https://ci.guix.gnu.org"
>            "https://bordeaux.guix.gnu.org"
> -          "https://berlin.guix.gnu.org"

I don't think there is an official deprecation notice, presumably because I don't think it has ever been official domain to get substitutes from. Guix System has never had it in its substitute urls you can check that in guix repo history in guix/store.scm file, looking for %default-substite-urls. The machine is called berlin, but the service it gives out, substitutes and cuirass, is called ci - ci.guix.gnu.org
