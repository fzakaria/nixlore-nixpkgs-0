From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/systemd-lib: preserve string context in toOption
Date: Wed, 28 Oct 2026 07:14:27 +0000
Message-ID: <542140.rc4397858031@nixpkgs.nixlore.dev>
In-Reply-To: <542140.rc4397741569@nixpkgs.nixlore.dev>
References: <542140@nixpkgs.nixlore.dev> <542140.rc4397741569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542140#discussion_r4397858031
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -347,6 +347,9 @@ rec {
>        "true"
>      else if x == false then
>        "false"
> +    else if builtins.isPath x then
> +      # preserve string context; toString on a path drops it

> Can't this also be an issue with things that describe mulitple paths, delimited by a colon?

this is only issue if something calls toString on a path
