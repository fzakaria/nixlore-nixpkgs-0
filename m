From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Mon, 05 Jan 2026 09:08:38 +0000
Message-ID: <470248.rc2660770326@nixpkgs.nixlore.dev>
In-Reply-To: <470248.rc2639693664@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.rc2639693664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2660770326
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
> @@ -0,0 +1,253 @@
> [...]
> +    system.build.nspawn =
> +      let
> +        toPythonStr =
> +          s:
> +          assert builtins.typeOf s == "string";
> +          # Hack: JSON strings are (AFAIK) valid Python expressions that
> +          # represent the exact same string.
> +          builtins.toJSON s;

That's clever! @kmein your call how to handle this. Also see my comment here <https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2660748943>.
