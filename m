From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: refactor substituters options
Date: Tue, 26 May 2026 18:23:51 +0000
Message-ID: <492722.rc3305969041@nixpkgs.nixlore.dev>
In-Reply-To: <492722.rc3297080038@nixpkgs.nixlore.dev>
References: <492722@nixpkgs.nixlore.dev> <492722.rc3297080038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722#discussion_r3305969041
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

Checking the same server for substitutes twice is wasted work, although it will still substitute, because guix substitute doesn't check the certificate. (it doesn't have to as the nars are signed)
