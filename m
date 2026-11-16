From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 20:19:05 +0000
Message-ID: <553364.rc4591022455@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580351197@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580351197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4591022455
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,459 @@ rec {
> [...]
> +                type = "integer";
> +              }
> +              // optionalAttrs (all isBool vals) {
> +                type = "boolean";
> +              }
>              )
> +          else if name == "nullor" then
> +            combineAnyOf [

See e784b3db91d40146213af748bf368a65865ae798

Leaving `anyOf = [ { type = ... }, { type = ... } ]` intact for `either` is the only safe thing we can do without implementing a merge engine I think

For example say branch A is `{ type = "integer", minimum = 0 }` and branch B is `{ type = "string" }` we cannot do `{ type: ["integer", "string"], minimum: 0 }`

branch A being `{ type = "string", pattern = "foo" }` and branch B being `{ type = "string", pattern = "bar" }` is another example
