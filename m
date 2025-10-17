From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pinchflat: make TZ variable optional
Date: Fri, 17 Oct 2025 15:14:52 +0000
Message-ID: <452647.rc2440353631@nixpkgs.nixlore.dev>
In-Reply-To: <452647.patch.b317daf271c2@nixpkgs.nixlore.dev>
References: <452647@nixpkgs.nixlore.dev> <452647.patch.b317daf271c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452647#discussion_r2440353631
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pinchflat.nix b/nixos/modules/services/misc/pinchflat.nix
> @@ -160,6 +159,7 @@ in
>            "PHX_SERVER=true"
>          ]
>          ++ optional cfg.selfhosted [ "RUN_CONTEXT=selfhosted" ]

```suggestion
        ++ optional cfg.selfhosted "RUN_CONTEXT=selfhosted"
```
or only use `optionals` cause many people get confused by `optional`
