From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: retain the runtime state file
Date: Mon, 26 Oct 2026 20:57:49 +0000
Message-ID: <575772.rc4382391680@nixpkgs.nixlore.dev>
In-Reply-To: <575772.patch.39b2cccebdbb@nixpkgs.nixlore.dev>
References: <575772@nixpkgs.nixlore.dev> <575772.patch.39b2cccebdbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575772#discussion_r4382391680
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -733,7 +733,10 @@ in
>          "multi-user.target"
>        ];
>        environment = {
> -        CONFIG_FILE = "/run/frigate/frigate.yml";
> +        # Frigate keeps some of its persistent runtime state in a file next to the configuration,
> +        # so the config must also live in persistent storage (even though we overwrite it on every
> +        # startup.)
> +        CONFIG_FILE = lib.mkDefault "/var/lib/frigate/frigate.yml";

```suggestion
        CONFIG_FILE = "/var/lib/frigate/frigate.yml";
```

People can very well use `lib.mkForce` here if they want to customize this.
