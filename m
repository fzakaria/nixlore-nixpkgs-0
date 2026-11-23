From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcs: 5.42.0 -> 5.63.0
Date: Mon, 23 Nov 2026 22:31:54 +0000
Message-ID: <591872.rc4672910984@nixpkgs.nixlore.dev>
In-Reply-To: <591872.patch.fab665d8c7d2@nixpkgs.nixlore.dev>
References: <591872@nixpkgs.nixlore.dev> <591872.patch.fab665d8c7d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591872#discussion_r4672910984
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
> @@ -4,68 +4,75 @@
> [...]
> +    in
> +    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
> +
>    installPhase = ''
>      runHook preInstall
>      install -Dm755 $GOPATH/bin/gcs -t $out/bin
>      runHook postInstall
>    '';

Instead of doing a custom `installPhase` to filter out what is installed, like I have originally done it, we could just set `subPackages = [ "." ];` and it will only build & install the main binary.
