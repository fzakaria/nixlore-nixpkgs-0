From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linphonePackages: update & refactor
Date: Sat, 20 Sep 2025 13:25:48 +0000
Message-ID: <444603.rc2365629807@nixpkgs.nixlore.dev>
In-Reply-To: <444603.patch.df7054275532@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev> <444603.patch.df7054275532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603#discussion_r2365629807
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/mk-linphone-derivation/default.nix b/pkgs/applications/networking/instant-messengers/linphone/mk-linphone-derivation/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ...
> +}@args:
> +stdenv.mkDerivation (
> +  finalAttrs:
> +  (lib.recursiveUpdate
> +    {
> +      inherit pname;
> +      version = linphoneVersion;

This is pretty confusing, because if `version` _is_ specified, it overrides this value.
