From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lovr: init 0.18.0.
Date: Wed, 25 Mar 2026 05:31:32 +0000
Message-ID: <502466.rc2985874609@nixpkgs.nixlore.dev>
In-Reply-To: <502466.patch.c49eca2c55b3@nixpkgs.nixlore.dev>
References: <502466@nixpkgs.nixlore.dev> <502466.patch.c49eca2c55b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502466#discussion_r2985874609
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lovr/package.nix b/pkgs/by-name/lo/lovr/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +    # LOVR's test/conf.lua disables graphics when CI is set
> +    export CI=1
> +    export HOME=$TMPDIR
> +    $out/bin/lovr $src/test
> +    runHook postInstallCheck
> +  '';
> +
> +  installPhase = ''

Probably good to put this after doInstallCheck too. The installCheck is the last step, basically, so it belongs last.
