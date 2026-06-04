From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: provide default plugins per Maven version to buildMavenPackage
Date: Thu, 04 Jun 2026 06:43:58 +0000
Message-ID: <527061.rc3354029461@nixpkgs.nixlore.dev>
In-Reply-To: <527061.patch.611036ab363e@nixpkgs.nixlore.dev>
References: <527061@nixpkgs.nixlore.dev> <527061.patch.611036ab363e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527061#discussion_r3354029461
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
> @@ -151,6 +152,10 @@ let
>            runHook preBuild
>  
>            mvnDeps=$(cp -dpR ${fetchedMavenDeps}/.m2 ./ && chmod +w -R .m2 && pwd)
> +          ${lib.optionalString useDefaultMavenPlugins ''
> +            cp -dpRn ${maven.defaultPluginsRepo}/.m2/. "$mvnDeps/.m2/"

I'm not crazy about the short and hidden name `.m2`. I know this is used by Maven itself (and it's hidden because it's placed in `~`) and has been previously used in Nixpkgs, but I think we should not propagate that convention and instead use a visible and more descriptive  name. At the very least `m2`, but I think something like `maven-repo` or maybe even `maven` would be better.
