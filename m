From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memos: init module
Date: Sat, 30 Aug 2025 17:35:34 +0000
Message-ID: <426687.rc2312034312@nixpkgs.nixlore.dev>
In-Reply-To: <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
References: <426687@nixpkgs.nixlore.dev> <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2312034312
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -0,0 +1,197 @@
> [...]
> +    environmentFile = lib.mkOption {
> +      type = lib.types.path;
> +      description = ''
> +        The environment file to use when starting Memos.
> +
> +        ::: {.note}
> +        By default, generated from {option}`services.memos.settings`.
> +        :::

No objection to having this note in the description. However it feels a _little_ redundant to repeat the `default` text (which is shown immediately after the description).

If you do have it in both places, this may be a good spot to have a clickable link:

```suggestion
        ::: {.note}
        By default, generated from [](opt-services.memos.settings).
        :::
```

or

```suggestion
        ::: {.note}
        By default, generated from [](opt-${opt.settings}).
        :::
```
