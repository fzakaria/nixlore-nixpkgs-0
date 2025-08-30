From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memos: init module
Date: Sat, 30 Aug 2025 17:34:36 +0000
Message-ID: <426687.rc2312034070@nixpkgs.nixlore.dev>
In-Reply-To: <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
References: <426687@nixpkgs.nixlore.dev> <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2312034070
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -0,0 +1,197 @@
> [...]
> +        By default, generated from {option}`services.memos.settings`.
> +        :::
> +      '';
> +      example = "/var/lib/memos/memos.env";
> +      default = envFileFormat.generate "memos.env" cfg.settings;
> +      defaultText = ''
> +        generated from {option}`services.memos.settings`
> +      '';

1. We need `literalMD` here to render this value as markdown.
   When we don't use `literalMD` or `literalExpression`, the docs render the value using `lib.generators.toPretty`, so this would render as a nix string instead of raw markdown.
2. If we add a `opt = options.services.memos` to the file, we can interpolate options to get their actual attrpath.
   This makes things easier to maintain if options get renamed, etc.
3. We could consider a clickable link here, but that's unusual in default text IIUC.
   Not shown in my suggestion, it'd look like: `[](#opt-${opt.settings})`

```suggestion
      defaultText = lib.literalMD ''
        generated from {option}`${opt.settings}`
      '';
```
