From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Sun, 01 Feb 2026 10:25:28 +0000
Message-ID: <458083.rc2751000536@nixpkgs.nixlore.dev>
In-Reply-To: <458083.rc2746110834@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.rc2746110834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2751000536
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

> I checked pkgs/by-name/ma/maven/build-maven-package.nix It doesn't remove xml files. /nix/store path of swt may be in the xml files

@mio-19 I wasn't talking about the xml metadata files removal, but only about the `find $out -exec touch` command...
