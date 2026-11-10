From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.10.4 -> 2026.11.1
Date: Tue, 10 Nov 2026 20:11:58 +0000
Message-ID: <583840.rc4529963411@nixpkgs.nixlore.dev>
In-Reply-To: <583840.patch.71ca608b5d3b@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev> <583840.patch.71ca608b5d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840#discussion_r4529963411
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygbl/default.nix b/pkgs/development/python-modules/pygbl/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    pyelftools
> +  ];
> +
> +  optional-dependencies = {
> +    crypto = [ cryptography ];
> +    lz4 = [ lz4 ];
> +    all =
> +      finalAttrs.passthru.optional-dependencies.crypto ++ finalAttrs.passthru.optional-dependencies.lz4;

```suggestion
      with finalAttrs.passthru.optional-dependencies; crypto ++ lz4;
```
or

```suggestion
      lib.concatAttrValues (lib.removeAttrs optional-dependencies [ "all" ]);
```
