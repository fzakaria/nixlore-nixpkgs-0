From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dovecot: init at 2.4.2, nixos/dovecot: support 2.4
Date: Mon, 09 Feb 2026 11:33:14 +0000
Message-ID: <488676.rc2782134954@nixpkgs.nixlore.dev>
In-Reply-To: <488676.patch.6d6bf79009c0@nixpkgs.nixlore.dev>
References: <488676@nixpkgs.nixlore.dev> <488676.patch.6d6bf79009c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488676#discussion_r2782134954
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -105,107 +114,207 @@ let
> [...]
> +        '')
> +
> +        # General plugin settings:
> +        # - sieve is mostly generated here, refer to `pluginSettings` to follow
> +        # the control flow.
> +        (concatMapAttrsStringSep "\n" (key: value: ''
> +          ${key} = ${value}
> +        '') cfg.pluginSettings)

This fails the test with:

```
doveconf: Fatal: Error in configuration file /etc/dovecot/dovecot.conf line 39: sieve_extensions: Unknown setting: sieve_extensions
```

And the test will pass if this is removed.
