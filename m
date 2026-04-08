From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Wed, 08 Apr 2026 13:58:17 +0000
Message-ID: <507676.rc3051833841@nixpkgs.nixlore.dev>
In-Reply-To: <507676.rc3051266276@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev> <507676.rc3051266276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#discussion_r3051833841
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
> @@ -136,7 +136,7 @@ in
>      # nixos.label would not rebuild manual pages
>      services.getty.greetingLine = mkDefault ''<<< Welcome to ${config.system.nixos.distroName} ${config.system.nixos.label} (\m) - \l >>>'';
>      services.getty.helpLine = mkIf (
> -      config.documentation.nixos.enable && config.documentation.doc.enable
> +      (config.documentation.nixos.enable or false) && (config.documentation.doc.enable or false)

> If its about the dependency inversion

Yes, the gettys have nothing to do with documentation. This modules simply has an option to display some generic text on login, it's the documentation module that should take care of configuring this to display some tips on getting help.
