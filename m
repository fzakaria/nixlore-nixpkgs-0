From: "angelodlfrtr" <angelodlfrtr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mustang-cli: init at 2.23.1
Date: Mon, 18 May 2026 18:39:07 +0000
Message-ID: <518374.rc3261195045@nixpkgs.nixlore.dev>
In-Reply-To: <518374.rc3260462965@nixpkgs.nixlore.dev>
References: <518374@nixpkgs.nixlore.dev> <518374.rc3260462965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518374#discussion_r3261195045
X-GitHub-Login: angelodlfrtr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mustang-cli/package.nix b/pkgs/by-name/mu/mustang-cli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share/Mustang-CLI
> +    install -Dm644 Mustang-CLI/target/Mustang-CLI-${mismatchedVersion}-SNAPSHOT.jar $out/share/Mustang-CLI
> +
> +    makeWrapper ${jre}/bin/java $out/bin/mustang-cli \

Thanks for pointing that out, I didn’t know about that. Updated
