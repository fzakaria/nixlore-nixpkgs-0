From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: warn about legacy runtime directory when necessary
Date: Sat, 01 Nov 2025 12:45:42 +0000
Message-ID: <457355.rc2483710534@nixpkgs.nixlore.dev>
In-Reply-To: <457355.patch.5dce07242bb3@nixpkgs.nixlore.dev>
References: <457355@nixpkgs.nixlore.dev> <457355.patch.5dce07242bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457355#discussion_r2483710534
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -207,7 +207,7 @@ let
>          default = "/run/anubis/${instanceName name}.sock";
>          description = ''
>            The address that Anubis listens to. See Go's [`net.Listen`](https://pkg.go.dev/net#Listen) for syntax.
> -          Use the prefix ${runtimeDirectoryPrefix "<instance name>"} when configuring multiple instances.
> +          Use the prefix "${runtimeDirectoryPrefix "<name>"}", the prefix /run/anubis is going to be deprecated.

```suggestion
          Use the prefix "${runtimeDirectoryPrefix "<name>"}". The prefix /run/anubis is deprecated.
```
(and below)
