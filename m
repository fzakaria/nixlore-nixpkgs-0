From: "fraggerfox" <fraggerfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yopass: init service
Date: Sun, 27 Sep 2026 16:14:50 +0000
Message-ID: <557242.rc4116038681@nixpkgs.nixlore.dev>
In-Reply-To: <557242.rc4115793753@nixpkgs.nixlore.dev>
References: <557242@nixpkgs.nixlore.dev> <557242.rc4115793753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557242#discussion_r4116038681
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/yopass.nix b/nixos/modules/services/web-apps/yopass.nix
> @@ -0,0 +1,480 @@
> [...]
> +    if lib.isBool v then
> +      lib.boolToString v
> +    else if lib.isAttrs v || lib.isList v then
> +      builtins.toJSON v
> +    else
> +      toString v;
> +
> +  # Named options below map 1:1 onto yopass-server's env vars (see

Re-reading your question, I now understood what you asked. One can set upstream envs directly, this is supported via `services.yopass.settings`, this is a freeform `attrset` passed through as environment variables. The named option also shows up in documentation when searching hence thought of adding them here for easy discoverability.

If trimming them down only to the essentials is the preferred way, I do not mind doing that.

Let me know what you think.
