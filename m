From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/papra: Improve module definition; Harden systemd service
Date: Sat, 22 Aug 2026 05:16:25 +0000
Message-ID: <550771.rc3835246926@nixpkgs.nixlore.dev>
In-Reply-To: <550771.rc3743813023@nixpkgs.nixlore.dev>
References: <550771@nixpkgs.nixlore.dev> <550771.rc3743813023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550771#discussion_r3835246926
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

I think this should still have a breaking-changes release note, given that the directory settings won't be automatically follow whatever value anyone might've set them to through `environmentFile` before. I don't thinks it's going to break a lot of people's setups, but it's nice to document just in case anyway. Something along the lines of

"The papra module is now hardening the systemd unit by default. If this breaks any of the configured directories, please reconfigure them through `services.papra.environment` to enable sandbox passthrough"

The release notes are located at `nixos/doc/manual/release-notes/rl-2611.section.md`
