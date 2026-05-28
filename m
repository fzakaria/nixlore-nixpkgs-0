From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{,jre-}bin-26: init at 26.0.1
Date: Thu, 28 May 2026 14:03:55 +0000
Message-ID: <506356.rc3318326811@nixpkgs.nixlore.dev>
In-Reply-To: <506356.patch.243558acc5c9@nixpkgs.nixlore.dev>
References: <506356@nixpkgs.nixlore.dev> <506356.patch.243558acc5c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506356#discussion_r3318326811
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux.nix b/pkgs/development/compilers/temurin-bin/jdk-linux.nix
> @@ -26,4 +26,7 @@ in
>  
>    jdk-25 = common { sourcePerArch = sources.jdk.openjdk25; };
>    jre-25 = common { sourcePerArch = sources.jre.openjdk25; };
> +
> +  jdk-26 = common { sourcePerArch = sources.jdk.openjdk26; };
> +  jre-26 = common { sourcePerArch = sources.jre.openjdk26; };

We didn't get the `__structuredAttrs` and `strictDeps` changes in via #484741 because it was superseded by #519192, which didn't include them.  :(

So now we either have to include them in this PR (for another mass rebuild), or make them conditional so they're only active for version 26.

I think making them conditional would be done here-ish, either by passing an optional arg in to the `jdk-*-base.nix` functions, or by `//`ing in these two settings.

At this point I think I'm in favor of the 26-only approach, so that we can hope to land this soon.  Hopefully next time someone does some other cleanup (or version bump) that requires a mass-rebuild we can clean it up.
