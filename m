From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Sun, 10 Aug 2025 20:54:12 +0000
Message-ID: <432529.rc2265436732@nixpkgs.nixlore.dev>
In-Reply-To: <432529.patch.f2f49e34d0de@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.patch.f2f49e34d0de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2265436732
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/contracts/default.nix b/nixos/modules/contracts/default.nix
> @@ -0,0 +1,154 @@
> [...]
> +                    type = submodule interface.config.output;
> +                  };
> +                };
> +              });
> +            };
> +            behaviorTest = mkOption {
> +              # The type should be more precise of course.
> +              # There should actually be a NixOSTest type.

Not sure. We could make `deferredModuleWith { class = "nixosTest"; }` a thing (or even `_class` to align with the module attribute syntax).
That's not an instantiated test though, but `package` would be a sufficent type for that. (quirky name though? probably fine)
