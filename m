From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Wed, 05 Aug 2026 19:23:56 +0000
Message-ID: <540530.rc3723388548@nixpkgs.nixlore.dev>
In-Reply-To: <540530.patch.01cc62cd183a@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev> <540530.patch.01cc62cd183a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#discussion_r3723388548
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/noctalia-greeter.nix b/nixos/modules/services/display-managers/noctalia-greeter.nix
> @@ -0,0 +1,130 @@
> [...]
> +        "/var/lib/noctalia-greeter".d = {
> +          inherit user group;
> +          mode = "0750";
> +        };
> +      }
> +      // optionalAttrs (cfg.settings != { }) {
> +        "/var/lib/noctalia-greeter/greeter.toml"."L+" = {
> +          argument = format.generate "greeter.toml" cfg.settings;

I did a little crosscheck with Claude sonnet 5, as I am not confident enough to claim such potential bug on my own and it says it should be this:
```diff
+ argument = "${format.generate "greeter.toml" cfg.settings}";
- argument = format.generate "greeter.toml" cfg.settings;
```
I didn't have time to test this yet.
