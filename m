From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] leantime: init with module at 3.6.2
Date: Sat, 07 Feb 2026 20:42:24 +0000
Message-ID: <487681.rc2778049391@nixpkgs.nixlore.dev>
In-Reply-To: <487681.patch.31e4c04a97e5@nixpkgs.nixlore.dev>
References: <487681@nixpkgs.nixlore.dev> <487681.patch.31e4c04a97e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487681#discussion_r2778049391
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/leantime.nix b/nixos/modules/services/web-apps/leantime.nix
> @@ -0,0 +1,278 @@
> [...]
> +            };
> +            LEAN_OIDC_DEFAULT_ROLE = mkOption {
> +              type = types.int;
> +              description = ''
> +                Default role for users created by OIDC. Default is editor.
> +              '';
> +              default = 20;
> +            };

```suggestion
            };
            LEAN_ALLOW_TELEMETRY = mkOption {
              type = types.bool;
              description = ''
                Send telemetry.
              '';
              default = false;
            };
```

I think it would be neet to have this options present since the upstream enables it by default. In my opinion we should provide an opt-in model, or at least have this option so users are aware of it.
