From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Sat, 30 May 2026 20:47:29 +0000
Message-ID: <509450.rc3329298655@nixpkgs.nixlore.dev>
In-Reply-To: <509450.r4395966365@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.r4395966365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3329298655
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -375,6 +376,119 @@ rec {
> [...]
> +    `system.stateVersion`.
> +
> +    When using this function, don't forget to add the option's value to
> +    `system.moduleStateRevisions."your.module.stateRevision"` when your module is
> +    enabled.
> +  */
> +  mkStateRevisionOption =
> +    config: name: migrations:

Let's make this easily extensible for later (e.g. [a min version](https://github.com/NixOS/nixpkgs/pull/509450/changes#r3107620851))

```suggestion
    { config, name, migrations }:
```

or (see below)

```suggestion
    { stateVersion, name, migrations }:
```
