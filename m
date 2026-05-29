From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/displayManager: replace ad-hoc type // { check } overrides
Date: Fri, 29 May 2026 23:00:36 +0000
Message-ID: <525738.rc3327314024@nixpkgs.nixlore.dev>
In-Reply-To: <525738.patch.e26bb57b735d@nixpkgs.nixlore.dev>
References: <525738@nixpkgs.nixlore.dev> <525738.patch.e26bb57b735d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525738#discussion_r3327314024
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
> @@ -211,6 +184,14 @@ in
> [...]
>          '';
>        }
> +      {
> +        assertion = cfg.defaultSession == null || lib.elem cfg.defaultSession cfg.sessionData.sessionNames;
> +        message = ''
> +          Default graphical session, '${toString cfg.defaultSession}', not found.
> +          Valid names for 'services.displayManager.defaultSession' are:
> +            ${lib.concatStringsSep "\n    " cfg.sessionData.sessionNames}

Beyond the scope of this PR, but if I was improving this assertion, I'd do something like:

```suggestion
          Default graphical session, ${toPretty cfg.defaultSession}, not found.
          Valid names for `${opts.defaultSession}' are:
            ${lib.concatStringsSep "\n    " cfg.sessionData.sessionNames}
```

(with `toPretty = lib.generators.toPretty { }` and `opts = options.services.displayManager` somewhere in scope)

I'd also consider adding `lib.options.showDefs opts.defaultSession.definitionsWithLocation` or `lib.options.showFiles opts.defaultSession.files` to the error.
