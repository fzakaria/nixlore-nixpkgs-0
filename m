From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: migrate from gnome-keyring to oo7
Date: Fri, 10 Jul 2026 03:17:34 +0000
Message-ID: <539810.rc3556159739@nixpkgs.nixlore.dev>
In-Reply-To: <539810.patch.71dadf01228a@nixpkgs.nixlore.dev>
References: <539810@nixpkgs.nixlore.dev> <539810.patch.71dadf01228a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539810#discussion_r3556159739
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -186,7 +186,16 @@ in
> [...]
> +
> +      (lib.mkIf (lib.versionOlder lib.version "26.11") ''
> +        The Secret Service provider used by COSMIC `gnome-keyring` is going
> +        to be replaced by `oo7` starting 26.11.
> +
> +        In case you find any issues with the new provider and need to keep
> +        using the old one, you can do so by setting `services.oo7.enable` to
> +        `false` and the option `services.gnome.gnome-keyring.enable` to `true`

```suggestion
        `false` and the option `services.gnome.gnome-keyring.enable` to `true`.
```
