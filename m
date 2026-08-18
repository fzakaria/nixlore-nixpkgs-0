From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: Add renewal fail config option
Date: Tue, 18 Aug 2026 21:59:16 +0000
Message-ID: <553704.rc3808245879@nixpkgs.nixlore.dev>
In-Reply-To: <553704.patch.e4fa43c0d4d3@nixpkgs.nixlore.dev>
References: <553704@nixpkgs.nixlore.dev> <553704.patch.e4fa43c0d4d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553704#discussion_r3808245879
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -1085,6 +1097,11 @@ in
>        [ "security" "acme" "defaults" "renewInterval" ]
>        (config: config.security.acme.renewInterval)
>      )
> +    (lib.mkChangedOptionModule
> +      [ "security" "acme" "renewIntervalFailed" ]
> +      [ "security" "acme" "defaults" "renewIntervalFailed" ]
> +      (config: config.security.acme.renewIntervalFailed)
> +    )

Why are you adding a changedOptionModule declaration?
