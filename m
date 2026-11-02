From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dnscache: run under systemd natively without mutable state
Date: Mon, 02 Nov 2026 03:48:50 +0000
Message-ID: <574229.rc4438753230@nixpkgs.nixlore.dev>
In-Reply-To: <574229.patch.ce0fa970c37a@nixpkgs.nixlore.dev>
References: <574229@nixpkgs.nixlore.dev> <574229.patch.ce0fa970c37a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574229#discussion_r4438753230
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscache.nix b/nixos/modules/services/networking/dnscache.nix
> @@ -89,6 +90,22 @@ in
> [...]
> +      postBuild = lib.mkOption {
> +        default = "";
> +        type = lib.types.lines;
> +        description = ''
> +          Shell commands run after the dnscache root directory has been
> +          assembled. They execute during the build of the root with the
> +          directory available as `$out`, allowing extra files to be
> +          created.

```suggestion
          created. (This is typically only useful if you've also set `package` to a
          dnscache variant that supports additional configuration data of some kind.)
```
