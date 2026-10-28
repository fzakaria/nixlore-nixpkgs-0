From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/systemd-lib: preserve string context in toOption
Date: Wed, 28 Oct 2026 06:56:34 +0000
Message-ID: <542140.rc4397741569@nixpkgs.nixlore.dev>
In-Reply-To: <542140.patch.38a9e3483bb8@nixpkgs.nixlore.dev>
References: <542140@nixpkgs.nixlore.dev> <542140.patch.38a9e3483bb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542140#discussion_r4397741569
X-GitHub-Login: flokli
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

Why is this limited to values wher `builtins.isPath` returns true?

Can't this also be an issue with things that describe mulitple paths, delimited by a colon?

(thinking about `ExecSearchPath`, `BindReadOnlyPaths` and similar).
