From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMix: support for MIX_TARGET
Date: Fri, 29 Aug 2025 18:53:41 +0000
Message-ID: <437325.rc2310877072@nixpkgs.nixlore.dev>
In-Reply-To: <437325.rc2307435545@nixpkgs.nixlore.dev>
References: <437325@nixpkgs.nixlore.dev> <437325.rc2307435545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437325#discussion_r2310877072
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -51,6 +52,8 @@ let
>          inherit version src;
>  
>          MIX_ENV = mixEnv;
> +        MIX_TARGET = mixTarget;
> +        MIX_BUILD_PREFIX = (if mixTarget == "host" then "" else "${mixTarget}_") + "${mixEnv}";

Thanks for pointing out this approach, I appreciate the feedback.  I often overlook stuff in the nixpkgs library for stuff like this.  Thanks also for the review and merge!
