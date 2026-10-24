From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/fail2ban: Add `actions` and `filters` options
Date: Sat, 24 Oct 2026 14:18:08 +0000
Message-ID: <565770.rc4367391901@nixpkgs.nixlore.dev>
In-Reply-To: <565770.rc4367262227@nixpkgs.nixlore.dev>
References: <565770@nixpkgs.nixlore.dev> <565770.rc4367262227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770#discussion_r4367391901
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -327,11 +338,75 @@ in
> [...]
>            can observe failed login attempts.
>            This module sets it to `"VERBOSE"` if
> -          not set otherwise, so enabling fail2ban can make SSH logs
> +          not set otherwise, so enabling Fail2ban can make SSH logs
>            more verbose.
> +
> +          IMPORTANT: When specifying multiline values make sure all lines
> +          (except the first one) are indented to prevent them from being

According to the [python3 docs](https://docs.python.org/3/library/configparser.html#supported-ini-file-structure) of the module [used by fail2ban](https://github.com/fail2ban/fail2ban/blob/6c88de71d201f864a2bec198217fd07ce47869b3/fail2ban/client/configparserinc.py#L33) the indentation needs to be "deeper than the first line of the value", but does not have to be consistent (I validated this using a python script).

I think the warning is detailed enough, assuming nobody indents the keys.
