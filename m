From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lact: allow configuring declaratively
Date: Tue, 19 Aug 2025 01:35:59 +0000
Message-ID: <427876.rc2283842275@nixpkgs.nixlore.dev>
In-Reply-To: <427876.patch.e2a516cf97ad@nixpkgs.nixlore.dev>
References: <427876@nixpkgs.nixlore.dev> <427876.patch.e2a516cf97ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427876#discussion_r2283842275
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/lact.nix b/nixos/modules/services/hardware/lact.nix
> @@ -25,15 +26,42 @@ in
> [...]
> +
> +        The easiest method of acquiring the settings is to delete
> +        {file}`/etc/lact/config.yaml`, enter your settings and look
> +        at the file.
> +
> +        ::: {.note}
> +        When `settings` is populated, the config file will be a symbolic link
> +        and thus LACT daemon will not be able to modify it through the GUI.

Sorry, late to the party.

> LACT daemon will not be able to modify it through the GUI

Since the daemon is run as root, I think it **can** modify any file if it **really** wants to.  Have you tested that the daemon will not modify it?
