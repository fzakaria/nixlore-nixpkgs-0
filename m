From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/papra: Improve module definition; Harden systemd service
Date: Tue, 18 Aug 2026 00:12:57 +0000
Message-ID: <550771.rc3799818028@nixpkgs.nixlore.dev>
In-Reply-To: <550771.rc3743813023@nixpkgs.nixlore.dev>
References: <550771@nixpkgs.nixlore.dev> <550771.rc3743813023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550771#discussion_r3799818028
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/papra.nix b/nixos/modules/services/web-apps/papra.nix
> @@ -85,7 +101,31 @@ in
> [...]
> +        ProtectHostname = true;
> +        ProtectProc = "invisible";
> +
> +        RestrictAddressFamilies = [
> +          "AF_UNIX"
> +          "AF_INET"
> +          "AF_INET6"
> +        ];

I think this might break someones setup if they have configured an ingestion folder in their home dirs.

You could maybe declare an option `ingestionFolder` and add it to `BindPaths` to work around it. It would still be a breaking change though, as people would need to go set this option by themselves. Maybe it would be good to add a release note?

https://docs.papra.app/guides/setup-ingestion-folder/
