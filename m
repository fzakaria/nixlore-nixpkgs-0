From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: do not attempt to show def-value in `_module.check` error
Date: Fri, 02 Oct 2026 18:40:28 +0000
Message-ID: <569232.rc4168719312@nixpkgs.nixlore.dev>
In-Reply-To: <569232.patch.909171f72085@nixpkgs.nixlore.dev>
References: <569232@nixpkgs.nixlore.dev> <569232.patch.909171f72085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569232#discussion_r4168719312
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/submodule-check-undeclared-inf-rec.nix b/lib/tests/modules/submodule-check-undeclared-inf-rec.nix
> @@ -0,0 +1,17 @@
> [...]
> +          default = "foo";
> +        };
> +      }
> +    ];
> +  };
> +
> +  # error: infinite recursion encountered
> +  # Tries to use `config.module` fixpoint to format the undeclared option error.

No it doesn't.
We don't need to describe a past state. Those are overly detailed and confusing.
Only the current requirement, like in the undeclared-throw test.
