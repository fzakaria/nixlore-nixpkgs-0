From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/console: ensure colors list is empty or contains 16 elements
Date: Sun, 06 Sep 2026 11:15:20 +0000
Message-ID: <478427.rc3943766933@nixpkgs.nixlore.dev>
In-Reply-To: <478427.patch.9ac5c6034355@nixpkgs.nixlore.dev>
References: <478427@nixpkgs.nixlore.dev> <478427.patch.9ac5c6034355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478427#discussion_r3943766933
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -77,7 +77,9 @@ in
>      };
>  
>      colors = lib.mkOption {
> -      type = with lib.types; listOf (strMatching "[[:xdigit:]]{6}");
> +      type =
> +        with lib.types;
> +        addCheck (listOf (strMatching "[[:xdigit:]]{6}")) (list: list == [ ] || builtins.length list == 16);

The idea is good, but the resulting type description leads to a very confusing error message if there is a number mismatch:

```
error: A definition for option `nodes.node_imperative.console.colors' is not of type `list of string matching the pattern [[:xdigit:]]{6}'. TypeError: Definition values:
       - In `/nix/store/gvrh6jh4vsy0nar7czahhzjnhvrsf058-source/nixos/tests/console.nix':
           [
             "002b36"
             "dc322f"
             "859900"
             "b58900"
           ...

```

Maybe it can be overridden like so?

```suggestion
      type =
        with lib.types;
        addCheck (listOf (strMatching "[[:xdigit:]]{6}")) (list: list == [ ] || builtins.length list == 16) // {
          description = "list of string matching the pattern [[:xdigit:]]{6}, consisting of exactly 0 or 16 elements";
        };
```

Alternatively, an entry in `assertions` would also work.
