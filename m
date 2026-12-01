From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] w3m: use /etc as the sysconfdir; nixos/w3m: init
Date: Tue, 01 Dec 2026 04:07:09 +0000
Message-ID: <595488.rc4749115072@nixpkgs.nixlore.dev>
In-Reply-To: <595488.patch.0b92d48bbe50@nixpkgs.nixlore.dev>
References: <595488@nixpkgs.nixlore.dev> <595488.patch.0b92d48bbe50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595488#discussion_r4749115072
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/w3m.nix b/nixos/modules/programs/w3m.nix
> @@ -0,0 +1,60 @@
> [...]
> +        value:
> +        if lib.isBool value then
> +          if value then "1" else "0"
> +        else
> +          lib.generators.mkValueStringDefault { } value;
> +    } " ";
> +  };
> +in

```suggestion
  settingsFormat = pkgs.formats.keyValue {
    mkKeyValue = lib.generators.mkKeyValueDefault {
      mkValueString =
        value:
        if lib.isBool value then
          if value then "1" else "0"
        else
          lib.generators.mkValueStringDefault { } value;
    } " ";
  };
in
```

Suggestion: use `pkgs.formats.keyValue` to follow the pattern in https://nixos.org/manual/nixos/unstable/#sec-settings-nix-representable.
