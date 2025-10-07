From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coqutil: 0.0.6 -> 0.0.7
Date: Tue, 07 Oct 2025 17:30:26 +0000
Message-ID: <449500.rc2411379955@nixpkgs.nixlore.dev>
In-Reply-To: <449500.patch.2a77d405ce81@nixpkgs.nixlore.dev>
References: <449500@nixpkgs.nixlore.dev> <449500.patch.2a77d405ce81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449500#discussion_r2411379955
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coqutil/default.nix b/pkgs/development/coq-modules/coqutil/default.nix
> @@ -25,14 +30,23 @@ mkCoqDerivation {
> [...]
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ stepbrobd ];
>    };
> -}
> +}).overrideAttrs
> +  (
> +    o:
> +    lib.optionalAttrs (lib.versionAtLeast o.version "0.0.7") {

I guess you also want to cover the cases where there is no `version` attribute, and when the version is `"dev"`.
