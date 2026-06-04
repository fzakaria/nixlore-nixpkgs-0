From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: add more context to enableWrappers description
Date: Thu, 04 Jun 2026 13:26:29 +0000
Message-ID: <527948.rc3356313360@nixpkgs.nixlore.dev>
In-Reply-To: <527948.rc3356242511@nixpkgs.nixlore.dev>
References: <527948@nixpkgs.nixlore.dev> <527948.rc3356242511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527948#discussion_r3356313360
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -181,8 +181,23 @@ in
> [...]
> +
> +        A normal interactive NixOS system requires SUID/SGID wrappers (e.g. for
> +        PAM and sudo). Disabling them, thus will lock you out from your system.
> +
> +        Disabling the SUID/SGID binaries is useful for non-interactive systems
> +        (like a firewall appliance) to minimize the attack surface. In the
> +        future, this might become available for interactive systems as well
> +        (e.g. with systemd's [run0](https://www.freedesktop.org/software/systemd/man/latest/run0).

Yes but there is no point in listing every niche option. It's a complex subject that is very much in flux. Pointing to run0 should be sufficient for a well-versed reader to figure out where to go next. And if you're not deep in the subject, the warning should be sufficient to not touch this option.

This is an option description not an essay. Let's please get this merged. You were concerned that people stumble over this option and mistakenly disable it. This change addresses that.
