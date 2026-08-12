From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-swap: add declarative backends.llama-cpp option
Date: Wed, 12 Aug 2026 08:20:17 +0000
Message-ID: <549947.rc3764729274@nixpkgs.nixlore.dev>
In-Reply-To: <549947.rc3752121601@nixpkgs.nixlore.dev>
References: <549947@nixpkgs.nixlore.dev> <549947.rc3752121601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549947#discussion_r3764729274
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
> @@ -7,7 +7,110 @@
> [...]
> +      cmd = "${lib.getExe' modelCfg.package "llama-server"} ${lib.escapeShellArgs args}";
> +    }
> +    // lib.optionalAttrs (modelCfg.aliases != [ ]) {
> +      inherit (modelCfg) aliases;
> +    }
> +    // lib.optionalAttrs (modelCfg.concurrencyLimit != null) {
> +      inherit (modelCfg) concurrencyLimit;
> +    }

Lets take your nixos test example:

```
                backends.llama-cpp = {
                  # Backend-level defaults inherited by all models
                  extraFlags = [
                    "--temp"
                    "0.2"
                    "--top-k"
                    "9"
                  ];

                  models = {
                    "smollm2-declarative" = {
                      model = smollm2-135m;
                      ctxSize = 1024;
                      aliases = [ "smollm2-decl-alias" ];
                    };
                    # This model overrides the inherited extraFlags instead of
                    # appending to them, and uses the default ctxSize.
                    "smollm2-declarative-override" = {
                      model = smollm2-135m;
                      extraFlags = [
                        "--temp"
                        "0.5"
                      ];
                    };
                  };
                };
```

If I wanted `"smollm2-declarative"` to have a llama-swap ttl of 60 or llama-swap `metadata` field is that something I can do here (via `services.llama-swap.backends.llama-cpp."smollm2-declarative"`?

Or do I need a separate block?

```
services.llama-swap.settings.models."smollm2-declarative".ttl = 60;
```
