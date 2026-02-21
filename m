From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: refactor substituters options
Date: Sat, 21 Feb 2026 11:03:20 +0000
Message-ID: <492722.rc2836086910@nixpkgs.nixlore.dev>
In-Reply-To: <492722.patch.6bb01e9a0cae@nixpkgs.nixlore.dev>
References: <492722@nixpkgs.nixlore.dev> <492722.patch.6bb01e9a0cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722#discussion_r2836086910
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -274,6 +269,19 @@ in
>          users.users = guixBuildUsers cfg.nrBuildUsers;
>          users.groups.${cfg.group} = { };
>  
> +        services.guix.substituters = {
> +          urls = [
> +            "https://ci.guix.gnu.org"
> +            "https://bordeaux.guix.gnu.org"
> +            "https://berlin.guix.gnu.org"

berlin.guix.gnu.org is deprecated. Currently it doesn't seem it would even be handing out a valid certificate. It is replaced by ci.guix.gnu.org.
