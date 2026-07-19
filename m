From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeconnect: add openFirewall option
Date: Sun, 19 Jul 2026 12:32:28 +0000
Message-ID: <543442.rc3610553129@nixpkgs.nixlore.dev>
In-Reply-To: <543442.patch.7008741788d8@nixpkgs.nixlore.dev>
References: <543442@nixpkgs.nixlore.dev> <543442.patch.7008741788d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543442#discussion_r3610553129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/kdeconnect.nix b/nixos/modules/programs/kdeconnect.nix
> @@ -19,6 +19,16 @@
> [...]
> +    openFirewall = lib.mkOption {
> +      type = lib.types.bool;
> +      default = true;
> +      description = ''
> +        Whether to open the TCP and UDP ports (1714-1764) needed by
> +        KDE Connect. Useful to disable when the package itself is
> +        installed elsewhere (e.g. via Home Manager) and only the
> +        system-level firewall rule is needed here.

```suggestion
        Whether to open the requires TCP and UDP ports (1714-1764) needed by KDE Connect.
```

I do not want to promote such unsupported configurations. Most modules have openFirewall options and I am fine with adding that, but we are not going to suggest to do such mash ups.
