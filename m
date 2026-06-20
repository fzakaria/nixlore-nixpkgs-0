From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Sat, 20 Jun 2026 22:21:03 +0000
Message-ID: <509610.rc3447587006@nixpkgs.nixlore.dev>
In-Reply-To: <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3447587006
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/autokuma.nix b/nixos/modules/services/monitoring/autokuma.nix
> @@ -0,0 +1,352 @@
> [...]
> +            __structuredAttrs = true;
> +          }
> +          ''
> +            valuePath="$TMPDIR/value"
> +            printf "%s" "$value" > "$valuePath"
> +            mkdir -p $out/autokuma
> +            jq ". | walk(select(. != null))" "$valuePath" > $out/autokuma/config.json
> +          ''

```suggestion
      environment.XDG_CONFIG_HOME = pkgs.runCommand "autokuma-config" {
        nativeBuildInputs = [ pkgs.jq ];
        value = builtins.toJSON cfg.settings;
        preferLocalBuild = true;
        __structuredAttrs = true;
      }
      ''
        valuePath="$TMPDIR/value"
        printf "%s" "$value" > "$valuePath"
        mkdir -p $out/autokuma
        jq ". | walk(select(. != null))" "$valuePath" > $out/autokuma/config.json
      ''
```
