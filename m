From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcs: 5.42.0 -> 5.63.0
Date: Mon, 23 Nov 2026 23:17:32 +0000
Message-ID: <591872.rc4673331667@nixpkgs.nixlore.dev>
In-Reply-To: <591872.rc4672910984@nixpkgs.nixlore.dev>
References: <591872@nixpkgs.nixlore.dev> <591872.rc4672910984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591872#discussion_r4673331667
X-GitHub-Login: iedame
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

That works, but we will lose test coverage, is that okay? I tested it and only `TestGoSourcesHaveCopyrightHeader` and `TestExtractArchivesMountsDMG` need to be skipped after that change, the root package has 8 tests and the other packages ~2600, which would no longer run.
