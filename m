From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openrc: init at 0.64.0; nixos/modular-services: make backend switchable; nixos/modular-services: add OpenRC consumer; nixos/tests: added openrc
Date: Fri, 04 Dec 2026 17:34:06 +0000
Message-ID: <597017.rc4803400771@nixpkgs.nixlore.dev>
In-Reply-To: <597017@nixpkgs.nixlore.dev>
References: <597017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597017#discussion_r4803400771
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/backend.nix b/nixos/modules/system/service/backend.nix
> @@ -0,0 +1,18 @@
> [...]
> +    example = "openrc";
> +    description = ''
> +      Which service manager backend handles NixOS modular services (`system.services`).
> +
> +      - `systemd`: generate systemd units.
> +      - `openrc`: generate OpenRC init scripts.
> +    '';
> +  };

Considering that these are the *system* modular services (as in pid 1), this option kind of suggests that you could pick a different init system for NixOS.
While surely that gets some people excited, I don't think NixOS is quite ready for that kind of change, and I can't tell from your commit messages or documentation whether that is a goal at all.

How should I expect this to work?
