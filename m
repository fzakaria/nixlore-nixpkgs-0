From: "eiskasten" <eiskasten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: Add renewal fail config option
Date: Wed, 19 Aug 2026 06:50:52 +0000
Message-ID: <553704.rc3810703571@nixpkgs.nixlore.dev>
In-Reply-To: <553704.rc3808245879@nixpkgs.nixlore.dev>
References: <553704@nixpkgs.nixlore.dev> <553704.rc3808245879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553704#discussion_r3810703571
X-GitHub-Login: eiskasten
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

in case in a beforehand deployment set the interval to high and only reduces it. without it won't trigger the service restart afaik. please correct me if i'm wrong though.
