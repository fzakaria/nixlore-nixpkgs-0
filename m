From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: clarify that root commands need a login shell
Date: Thu, 02 Jul 2026 14:39:12 +0000
Message-ID: <534690.rc3513909541@nixpkgs.nixlore.dev>
In-Reply-To: <534690.patch.e209c156788e@nixpkgs.nixlore.dev>
References: <534690@nixpkgs.nixlore.dev> <534690.patch.e209c156788e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534690#discussion_r3513909541
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/preface.md b/nixos/doc/manual/preface.md
> @@ -7,5 +7,10 @@ Additional information regarding the Nix package manager and the Nixpkgs project
>  If you encounter problems, please report them on the [`Discourse`](https://discourse.nixos.org), the [Matrix room](https://matrix.to/#/%23nix:nixos.org), or on the [`#nixos` channel on Libera.Chat](irc://irc.libera.chat/#nixos). Alternatively, consider [contributing to this manual](#chap-contributing). Bugs should be reported in [NixOS’ GitHub issue tracker](https://github.com/NixOS/nixpkgs/issues).
>  
>  ::: {.note}
> -Commands prefixed with `#` have to be run as root, either requiring to login as root user or temporarily switching to it using `sudo` for example.
> +Commands prefixed with `#` have to be run as root, either by logging in

Don't be afraid to split sentences.

Short is good.  Less words is more clarity.

````suggestion
Commands prefixed with `#` have to be run as root.

To become root in a login-shell:

```
sudo -i
``` 

```
su -
```

````

Preferably this should not be in the preface. By the time the reader reaches the upgrading chapter it's been forgotten pretty likely.

Lets just put this directly into upgrading as a prerequisite. we will de-duplicate this later.
