From: "dshatz" <dshatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.chromium: add nativeMessagingHosts.packages
Date: Wed, 14 Oct 2026 12:11:01 +0000
Message-ID: <569037.rc4270564992@nixpkgs.nixlore.dev>
In-Reply-To: <569037.rc4260885500@nixpkgs.nixlore.dev>
References: <569037@nixpkgs.nixlore.dev> <569037.rc4260885500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569037#discussion_r4270564992
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
> @@ -8,13 +8,36 @@
> [...]
>      DefaultSearchProviderSuggestURL = cfg.defaultSearchProviderSuggestURL;
>      ExtensionInstallForcelist = cfg.extensions;
>    };
> +  nativeMessagingHostsPackages =
> +    cfg.nativeMessagingHosts.packages
> +    ++ lib.optionals cfg.enablePlasmaBrowserIntegration [
> +      cfg.plasmaBrowserIntegrationPackage
> +    ];

Something like this? Not sure how to move it into config block
