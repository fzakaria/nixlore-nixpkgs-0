From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/n8n: fix malformed env vars
Date: Tue, 11 Nov 2025 14:08:22 +0000
Message-ID: <460609.rc2514375625@nixpkgs.nixlore.dev>
In-Reply-To: <460609.patch.5537ea26424f@nixpkgs.nixlore.dev>
References: <460609@nixpkgs.nixlore.dev> <460609.patch.5537ea26424f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460609#discussion_r2514375625
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -59,16 +59,16 @@ in
>              readOnly = true;
>            };
>            N8N_DIAGNOSTICS_ENABLED = lib.mkOption {
> -            type = with lib.types; coercedTo bool toString str;
> -            default = false;
> +            type = lib.types.str;
> +            default = "false";

What about just replacing `toString` with `builtins.toJSON`?

```console
nix-repl> builtins.toJSON true
"true"

nix-repl> builtins.toJSON false
"false"
```

The name of that function doesn't have the clearest intentions, but at least we can keep the current interface where we take a boolean from the user.

```suggestion
            type = with lib.types; coercedTo bool builtins.toJSON str;
            default = false;
```
