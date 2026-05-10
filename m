From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: enable tlsdesc on i686, x86_64 linux
Date: Sun, 10 May 2026 01:47:27 +0000
Message-ID: <518519.rc3214168003@nixpkgs.nixlore.dev>
In-Reply-To: <518519.rc3214135402@nixpkgs.nixlore.dev>
References: <518519@nixpkgs.nixlore.dev> <518519.rc3214135402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518519#discussion_r3214168003
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -314,6 +314,26 @@ let
> [...]
>      if targetPlatform ? gcc.tune then findBestTuneApproximation targetPlatform.gcc.tune else null;
>  
> +  tlsDialect =
> +    if
> +      # Support status on non-Linux systems is a bit unclear.
> +      targetPlatform.isLinux
> +      # The different ways of doing TLS shouldn't matter with static linking.
> +      && targetPlatform.hasSharedLibraries

I was being a bit defensive here, since this flag is just meaningless - everything should just get relaxed to `local-exec` at executable link time. Let's see if this works out fine.
