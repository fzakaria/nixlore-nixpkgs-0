From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleepwatcher: init at 2.2.1
Date: Sat, 01 Nov 2025 20:02:56 +0000
Message-ID: <455927.rc2483894434@nixpkgs.nixlore.dev>
In-Reply-To: <455927.patch.c582770baaae@nixpkgs.nixlore.dev>
References: <455927@nixpkgs.nixlore.dev> <455927.patch.c582770baaae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455927#discussion_r2483894434
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sleepwatcher/package.nix b/pkgs/by-name/sl/sleepwatcher/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/man/man8
> +    install -m 0755 sleepwatcher $out/bin/sleepwatcher
> +    install -m 0444 ../sleepwatcher.8 $out/share/man/man8/sleepwatcher.8
> +  '';
> +
> +  meta = {

Missing `meta.mainProgram`, which should be set to `"sleepwatcher"`
