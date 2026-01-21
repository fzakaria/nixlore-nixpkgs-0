From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turingplus: init at 6.2.1, opentxl: init at 11.3.7
Date: Wed, 21 Jan 2026 17:24:32 +0000
Message-ID: <446211.rc2713595989@nixpkgs.nixlore.dev>
In-Reply-To: <446211.rc2713330774@nixpkgs.nixlore.dev>
References: <446211@nixpkgs.nixlore.dev> <446211.rc2713330774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446211#discussion_r2713595989
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turingplus/package.nix b/pkgs/by-name/tu/turingplus/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    make -C test
> +
> +    runHook postCheck
> +  '';

Done using `checkFlags` (in this case, `-C test` is telling make to run in the directory `test` rather than to run a task named `test`)
