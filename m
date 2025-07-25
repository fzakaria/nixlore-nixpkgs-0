From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Fri, 25 Jul 2025 16:19:03 +0000
Message-ID: <426875.rc2231545159@nixpkgs.nixlore.dev>
In-Reply-To: <426875.rc2218139657@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev> <426875.rc2218139657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2231545159
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,924 @@
> [...]
> +      default = "crowdsec";
> +    };
> +
> +    group = mkOption {
> +      type = types.str;
> +      description = "The group to run crowdsec as";
> +      default = "crowdsec";
> +    };

I mean systemd’s `DynamicUser=` feature.
`User=` can remain as-is to specify the name.

With `systemd.services.<NAME>..serviceConfig.dynamicUser = true`, systemd will create an ephemeral user while the service is running and manage file permissions.

According to [RFC 0052] / [this comment], `dyanmicUser` is preferred where it works well.

The primary restriction of dynamicUser is that it can’t share state with other services/users; however, this doesn’t appear (to me) to be an issue for crowdsec.

We’d need to use [systemd’s provided directories][1].

If it’s not viable to use dynamicUser, than the user/group config should stay as-is.

And we wouldn’t create a user/group here
https://github.com/NixOS/nixpkgs/blob/3e9c7e5c0dabf27e365d553630990a64a1f340ab/nixos/modules/services/security/crowdsec.nix#L908-L916

---

I’ll test this out on my system and see if any issues occur if I try to switch it to dynamicUser.

[RFC 0052]: https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md
[this comment]: https://github.com/NixOS/nixpkgs/blob/0144ce63f81583f02c967f9fecf0b8294cf5a358/nixos/modules/misc/ids.nix#L6-L19
[1]: https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=
