From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/homebox: update module
Date: Tue, 26 Aug 2025 15:12:58 +0000
Message-ID: <436651.rc2301326685@nixpkgs.nixlore.dev>
In-Reply-To: <436651.rc2299120039@nixpkgs.nixlore.dev>
References: <436651@nixpkgs.nixlore.dev> <436651.rc2299120039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436651#discussion_r2301326685
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -80,56 +96,74 @@ in
> [...]
> -          "AF_INET"
> -          "AF_INET6"
> -          "AF_NETLINK"
> +    systemd =
> +      let
> +        workDir =
> +          if (lib.strings.hasPrefix "file://" cfg.settings.HBOX_STORAGE_CONN_STRING) then
> +            lib.strings.replaceStrings [ "file://" ] [ "" ] cfg.settings.HBOX_STORAGE_CONN_STRING

I'm worried about this extra directory creation logic for folders outside of systemd's concern, especially with us parsing the connection string.

I'm thinking edge cases like a samba/nfs mount. That should already be created. And thus `tmpfiles.rules` wouldn't be necessary.

I think we should:
1. set `StateDirectory=homebox/${cfg.settings.HBOX_STORAGE_PREFIX_PATH}`
2. set the default for `settings.HBOX_STORAGE_CONN_STRING` to `$STATE_DIRECTORY/homebox` (since users can override the base for StateDirectory in systemd)
3. Stop setting `WorkingDirectory=`

Resulting in:

1. Systemd will create and chown `$STATE_DIRECTORY/homebox/${cfg.settings.HBOX_STORAGE_PREFIX_PATH}` for us
2. If a user overwrites `HBOX_STORAGE_CONN_STRING` they can be responsible for ensuring it exists and is owned properly (no more guessing/parsing the connection string)
3. The unit will run within the specified User's home as we set `User=` in the unit, which is fine because we've specified the dataFolder so any temp stuff can live in ~ of the running user.
