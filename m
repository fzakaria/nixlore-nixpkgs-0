From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.warnOnInstantiate: only warn when instantiating
Date: Tue, 07 Jul 2026 17:19:51 +0000
Message-ID: <538143.rc3538398002@nixpkgs.nixlore.dev>
In-Reply-To: <538143.patch.45b1d86440bf@nixpkgs.nixlore.dev>
References: <538143@nixpkgs.nixlore.dev> <538143.patch.45b1d86440bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538143#discussion_r3538398002
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -254,19 +266,17 @@ in
> [...]
> -        { }
> -    );
> +    // genAttrs paths (name: warn msg drv.${name})
> +    // genAttrs (drv.outputs or [ ]) (name: warnOnInstantiate msg drv.${name})
> +    // {
> +      ${if isFunction (drv.overrideAttrs or null) then "overrideAttrs" else null} =
> +        args: warnOnInstantiate msg (drv.overrideAttrs args);
> +    };

Here's a little less DRY way to golf the total number of attrsets.

```suggestion
      outputs = genAttrs (drv.outputs or [ ]) (name: warnOnInstantiate msg drv.${name});
    in
    drv
    // {
      ${if drv ? drvPath   then "drvPath"   else null} = warn msg drv.drvPath;
      ${if drv ? outPath   then "outPath"   else null} = warn msg drv.outPath;
      ${if drv ? shellPath then "shellPath" else null} = warn msg drv.shellPath;
      ${if isFunction (drv.overrideAttrs or null) then "overrideAttrs" else null} =
        args: warnOnInstantiate msg (drv.overrideAttrs args);
    }
    // outputs;
```

I'm fine with what you've got, though.
