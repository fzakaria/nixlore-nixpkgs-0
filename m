From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Wed, 31 Dec 2025 14:30:03 +0000
Message-ID: <475183.rc2655480280@nixpkgs.nixlore.dev>
In-Reply-To: <475183.rc2655314565@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev> <475183.rc2655314565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655480280
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -1,165 +1,60 @@
> [...]
> +        fsnotifier = _idea-oss.fsnotifier;
>        }
> +      // extras
>      );
>  
> +  # Common build overrides, fixes, etc.
> +  # TODO: These should eventually be moved outside of this file
> +  pyCharmCommonOverrides = (

Sounds good! If it's okay I would still like to do this in a follow-up PR with the `lib.extendMkDerivation` switch.
