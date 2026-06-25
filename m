From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freescout: init at 1.8.225
Date: Thu, 25 Jun 2026 16:17:34 +0000
Message-ID: <535307.rc3475922244@nixpkgs.nixlore.dev>
In-Reply-To: <535307.patch.026e7e0afc5c@nixpkgs.nixlore.dev>
References: <535307@nixpkgs.nixlore.dev> <535307.patch.026e7e0afc5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535307#discussion_r3475922244
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freescout.nix b/nixos/modules/services/web-apps/freescout.nix
> @@ -0,0 +1,494 @@
> [...]
> +  phpPackage = cfg.phpPackage.buildEnv {
> +    # As of php8.5 opcache is required and automatically compiled in and thus is not available in
> +    # all anymore. To keep compatibility with older versions, still add if available.
> +    extensions =
> +      { all, enabled }: enabled ++ [ all.iconv ] ++ (lib.optional (all ? opcache) all.opcache);
> +    # Don't report deprecations as they are not relevant ot us
> +    extraConfig = ''
> +      error_reporting = E_ALL ^ E_DEPRECATED

Doesn't this give you random PHP errors (depending on the software quality more or less)?
I think the reason to disable error reporting by default is not only misguided security-by-obscurity, but also this might give you sensitive data being exposed if you're very unlucky.
