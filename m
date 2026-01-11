From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: 3.5.10 -> 3.6.0
Date: Sun, 11 Jan 2026 15:01:18 +0000
Message-ID: <478899.rc2679679232@nixpkgs.nixlore.dev>
In-Reply-To: <478899.patch.9f30510ec306@nixpkgs.nixlore.dev>
References: <478899@nixpkgs.nixlore.dev> <478899.patch.9f30510ec306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478899#discussion_r2679679232
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicale/package.nix b/pkgs/by-name/ra/radicale/package.nix
> @@ -25,14 +25,13 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>        vobject
>        pika
>        requests
> -      pytz # https://github.com/Kozea/Radicale/issues/816
>        ldap3
>      ]
> -    ++ passlib.optional-dependencies.bcrypt;
> +    ++ libpass.optional-dependencies.bcrypt;

We could add
```suggestion
    ++ libpass.optional-dependencies.argon2
    ++ libpass.optional-dependencies.bcrypt;
```
which is an optional dependency.
