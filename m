From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Fri, 30 Jan 2026 12:45:09 +0000
Message-ID: <458083.rc2746110834@nixpkgs.nixlore.dev>
In-Reply-To: <458083.patch.f184341c7712@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.patch.f184341c7712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2746110834
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,234 @@
> [...]
> +        -Dpackaging=jar \
> +        -Dversion=4.36 \
> +        -Dmaven.repo.local=$out/.m2
> +    '';
> +    postInstall = ''
> +      rm -rf $out/.m2/repository/org/eclipse/swt
> +      find $out -type f -name "maven-metadata-*.xml" -delete
> +      find $out -exec touch -t 197001010000 {} +

Are you sure this is needed? I am pretty sure Nix automatically does that.
