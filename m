From: "angelodlfrtr" <angelodlfrtr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mustang-cli: init at 2.23.1
Date: Sat, 09 May 2026 19:32:02 +0000
Message-ID: <518374.rc3213782573@nixpkgs.nixlore.dev>
In-Reply-To: <518374.rc3213677324@nixpkgs.nixlore.dev>
References: <518374@nixpkgs.nixlore.dev> <518374.rc3213677324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518374#discussion_r3213782573
X-GitHub-Login: angelodlfrtr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mustang-cli/package.nix b/pkgs/by-name/mu/mustang-cli/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  mvnHash = "sha256-ekSgGKY3OMFAEM3bNByBXrU3tpbDcbJ0fmCTRz7NIkA=";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share/Mustang-CLI
> +    install -Dm644 Mustang-CLI/target/Mustang-CLI-2.22.1-SNAPSHOT.jar $out/share/Mustang-CLI

Yes I was thinking of that, I was wondering whether to make it more complex using glob matching or wait for next release and see if the version is set correctly upstream (an then use version number + nix-update).

The version mismatch is [here](https://github.com/ZUGFeRD/mustangproject/blob/6418c811bcff0d993c9ee2403cefb6fa2331fe2f/Mustang-CLI/pom.xml#L6). (tag core-2.23.0 but 2.22.1 defined for package def)

What do you think?
