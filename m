From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Sat, 19 Sep 2026 07:28:44 +0000
Message-ID: <495303.rc4052550136@nixpkgs.nixlore.dev>
In-Reply-To: <495303.patch.f894d420f4d0@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev> <495303.patch.f894d420f4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#discussion_r4052550136
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/hardcoded-secret.nix b/nixos/modules/testing/hardcoded-secret.nix
> @@ -0,0 +1,127 @@
> [...]
> +                    '';
> +                    default = "/run/hardcodedsecrets/${name}";
> +                  };
> +                };
> +              };
> +            };
> +
> +            content = mkOption {

i wonder if we should perhaps factor out provider-specific options into a namespace of their own. not because i'd like having to type more, of course, but if we were to ever add more stuff to the generic interface of contracts than just the `input` / `output` (or whatever we'd call those), that could constitute a breaking change for any providers that used the name of said new attribute.
