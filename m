From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: automatically add testVersion where possible
Date: Thu, 11 Nov 2021 14:20:51 +0000
Message-ID: <144503.rc747538669@nixpkgs.nixlore.dev>
In-Reply-To: <144503.rc747523893@nixpkgs.nixlore.dev>
References: <144503@nixpkgs.nixlore.dev> <144503.rc747523893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144503#discussion_r747538669
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/add-test-version.sh b/maintainers/scripts/add-test-version.sh
> @@ -0,0 +1,62 @@
> [...]
> +# We start making changes below this line. Undo them when needed.
> +
> +# Add the testVersion argument to the main file
> +sed -zi "0,/{/{s/{\(.*\)}:/{\1, testVersion, $PNAME}:/}" $FILE
> +sed -i "s/meta =/passthru.tests.version = testVersion { package = $PNAME; };\n\n meta =/" $FILE
> +
> +nixpkgs-fmt $FILE
> +timeout 120 nix-build . -A $PNAME.tests.version

I have it at 120 to allow some time for nix-build to start up and actually build/fetch the package.
