From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Sun, 07 Sep 2025 14:46:13 +0000
Message-ID: <432529.rc2328714550@nixpkgs.nixlore.dev>
In-Reply-To: <432529.patch.4137216103f7@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.patch.4137216103f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2328714550
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -479,6 +479,26 @@ in
> [...]
>  
> +    # I would prefer to have these in the "default" attr of the `services.stash.passwordFile` option
> +    # but I couldn't make it work.
> +    services.stash.passwordFile.input = mkIf (cfg.passwordFile != null) {
> +      owner = cfg.user;
> +      group = cfg.group;
> +      mode = "0400";
> +    };

I think `services.stash.passwordFile.input = mkIf (cfg.passwordFile != null) ..` would never have the intended consequence of setting `services.stash.passwordFile.input` only if `services.stash.passwordFile.provider` is set.

This very definition mandates `cfg.passwordFile != null` since it includes at least `{ input = «thunk»; }`. I think I managed to illustrate that with the following reproducer:
```console
❯ nix-instantiate --json --eval --expr '
  let inherit (import <nixpkgs> {}) lib; in
  (lib.evalModules {
    modules = [
      ({ config, ... }:{
        options.foo = lib.mkOption {
          type = lib.types.nullOr (lib.types.submodule ({
            options.bar = lib.mkOption {
              type = lib.types.str;
            };
          }));
          default = null;
        };
        config.foo.bar = lib.mkIf (lib.traceVal config.foo != null) "qux";
      })
    ];
  }).config.foo.bar
'
trace: { bar = «thunk»; }
"qux"
```
Observe that `config.foo.bar` evaluates to `"qux"` even though that is supposedly only meant to happen if `foo` is actually defined.

Am I on to something here?
