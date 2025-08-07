From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dte: init at 1.11.1
Date: Thu, 07 Aug 2025 18:41:11 +0000
Message-ID: <431127.rc2261145408@nixpkgs.nixlore.dev>
In-Reply-To: <431127.rc2260254504@nixpkgs.nixlore.dev>
References: <431127@nixpkgs.nixlore.dev> <431127.rc2260254504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431127#discussion_r2261145408
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dte/package.nix b/pkgs/by-name/dt/dte/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  postInstall = ''
> +    mv $out/usr/local/* $out
> +    rm -rf $out/usr
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {

I don't know where it currently pulls the version from so I agree that the version you recommended should probably be used here.

It's not part of the derivation so pass from me otherwise.
