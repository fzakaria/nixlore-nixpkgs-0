From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sandhole: init module
Date: Fri, 02 Jan 2026 10:01:09 +0000
Message-ID: <476020.rc2657424481@nixpkgs.nixlore.dev>
In-Reply-To: <476020.rc2657097712@nixpkgs.nixlore.dev>
References: <476020@nixpkgs.nixlore.dev> <476020.rc2657097712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476020#discussion_r2657424481
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sandhole.nix b/nixos/modules/services/networking/sandhole.nix
> @@ -0,0 +1,163 @@
> [...]
> +          all unprivileged TCP ports (i.e. >= 1024) will be opened.
> +          :::
> +
> +        '';
> +        example = true;
> +      };
> +
> +      settings = lib.mkOption {

It seems that most modules that use `types.attrsOf` have an empty attribute set as the default. Sandhole itself has sensible default values except for `domain`, which must be set by the user.
