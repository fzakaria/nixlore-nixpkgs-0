From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lact: allow configuring declaratively
Date: Tue, 19 Aug 2025 02:10:50 +0000
Message-ID: <427876.rc2283885092@nixpkgs.nixlore.dev>
In-Reply-To: <427876.rc2283842275@nixpkgs.nixlore.dev>
References: <427876@nixpkgs.nixlore.dev> <427876.rc2283842275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427876#discussion_r2283885092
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

I know nix store is mounted read-only now.

I have seen a service run by root modify its config file which is in nix store long time ago.  That's why I ask for a test.
