From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: add `programs.ssh.hosts` to specify `Host ...` defintions
Date: Wed, 14 Oct 2026 15:40:09 +0000
Message-ID: <570368.rc4272947830@nixpkgs.nixlore.dev>
In-Reply-To: <570368.rc4191030753@nixpkgs.nixlore.dev>
References: <570368@nixpkgs.nixlore.dev> <570368.rc4191030753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570368#discussion_r4272947830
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

Hmm you are right, the lack of possibility of doing these kind of settings can be a real pain. I rewrote the PR to be modeled after PAM, with links in the main commit message to discussions that reason this.
