From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Sun, 26 Jul 2026 20:57:59 +0000
Message-ID: <508608.rc3653418313@nixpkgs.nixlore.dev>
In-Reply-To: <508608.patch.e0d32272adf7@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.patch.e0d32272adf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3653418313
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -47,6 +56,24 @@ let
> [...]
>    ];
> +  # newuidmap opens these with O_NOFOLLOW, no symlinks in /etc.
> +  subIdFiles = [
> +    "subuid"
> +    "subgid"
> +  ];
> +  # Bind-mount into /etc when /etc is writable but the files live elsewhere.
> +  bindSubIdFiles = !cfg.static && !immutableEtc && cfg.passwordFilesLocation != "/etc";

This should just be:

```suggestion
  bindSubIdFiles = !cfg.static && cfg.passwordFilesLocation != "/etc";
```

Ideally, also move this condition down to where the mounts are declared so it's consistent with what we do with the /etc symlinks.
