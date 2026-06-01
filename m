From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi-daemon: disable the full mDNS NSS module by default
Date: Mon, 01 Jun 2026 20:41:59 +0000
Message-ID: <526821.rc3337053661@nixpkgs.nixlore.dev>
In-Reply-To: <526821.rc3336834942@nixpkgs.nixlore.dev>
References: <526821@nixpkgs.nixlore.dev> <526821.rc3336834942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526821#discussion_r3337053661
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -262,6 +262,28 @@ in
>        '';
>      };
>  
> +    nssmdns_full = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;

As far as I understand it, `stateVersion` is for versioning state, not config. I.e., breaking changes on unstable are considered fine as long as they don't corrupt state in some way.

From the README:

> Use `lib.versionAtLeast config.system.stateVersion "24.05"` on backward incompatible changes which may corrupt, change or update the **state** stored on existing setups.
