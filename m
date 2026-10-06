From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: add `programs.ssh.hosts` to specify `Host ...` defintions
Date: Tue, 06 Oct 2026 08:30:10 +0000
Message-ID: <570368.rc4193151345@nixpkgs.nixlore.dev>
In-Reply-To: <570368.rc4191030753@nixpkgs.nixlore.dev>
References: <570368@nixpkgs.nixlore.dev> <570368.rc4191030753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570368#discussion_r4193151345
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -124,6 +134,56 @@ in
> [...]
> +        description = ''
> +          Per-host (or host-pattern) client configuration, as a list of
> +          `Host` blocks added to {file}`ssh_config`. Every attribute of a
> +          list entry besides `name` becomes a `Key Value` line inside
> +          that entry's block; boolean values are rendered as `yes`/`no`.
> +
> +          The order of the list matters, because {manpage}`ssh_config(5)`
> +          applies the *first* obtained value for each keyword.

> Perhaps instead of a list this should be an attrset keyed by name to allow merging/overriding?

That's what I too thought of first, but as documented above, order does matter for this file, and Nix attribute sets are unordered. In case you need to override a host entry in the list, since `ssh` is supposed to apply the settings of the *first* matching host, you can use `lib.mkBefore`.

> Should we document that entries from different modules create separate `Host` blocks, even when the names match?

You mean that we should write that the module doesn't perform a sophisticated merge? Merging list elements like this sounds computationally so non-trivial, that as a user I'd expect this behavior to be written if it exists. The trivial behavior IMO, is to write `Host ${name}` block per list element.

> Keeping the list ordered makes sense for SSH, but I'd expect settings from different modules to merge based on RFC 42's `settings` pattern.

This RFC doesn't seem to provide detailed answer for what should be the Nixpkgs idiom when order in the config file does matter, so I think users should not expect this setting to be so RFC42-idiomatic.
