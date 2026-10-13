From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: add `programs.ssh.hosts` to specify `Host ...` defintions
Date: Tue, 13 Oct 2026 20:40:23 +0000
Message-ID: <570368.rc4263779714@nixpkgs.nixlore.dev>
In-Reply-To: <570368.rc4191030753@nixpkgs.nixlore.dev>
References: <570368@nixpkgs.nixlore.dev> <570368.rc4191030753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570368#discussion_r4263779714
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

> Could we use keyed submodules with explicit ordering? That would preserve SSH precedence while allowing settings to merge. With separate entries for the same host, `Port = lib.mkForce 2222` can lose to `Port = lib.mkDefault 22`, depending on import order.

Could you maybe give a Nix example and how that would translate to the ssh config file?
