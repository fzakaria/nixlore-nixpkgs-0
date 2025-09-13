From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-cpp: 1.20.0 -> 1.22.0, opentelemetry-proto: 1.5.0 -> 1.7.0
Date: Sat, 13 Sep 2025 20:53:35 +0000
Message-ID: <440194.rc2346950779@nixpkgs.nixlore.dev>
In-Reply-To: <440194.rc2346313423@nixpkgs.nixlore.dev>
References: <440194@nixpkgs.nixlore.dev> <440194.rc2346313423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440194#discussion_r2346950779
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
> @@ -85,11 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
>      "dev"
>    ];
>  
> -  postInstall = ''
> -    substituteInPlace $out/lib/cmake/opentelemetry-cpp/opentelemetry-cpp*-target.cmake \
> -      --replace-quiet "\''${_IMPORT_PREFIX}/include" "$dev/include"
> -  '';
> -

Before removing, I checked that if I change it to `--replace-fail`, the package indeed fails to build

```
opentelemetry-cpp> substituteStream() in derivation opentelemetry-cpp-1.22.0: ERROR: pattern \$\{_IMPORT_PREFIX\}/include doesn't match anything in file '/nix/store/b393r7qm1pms16n98gz4mlha8ib8m7nh-opentelemetry-cpp-1.22.0/lib/cmake/opentelemetry-cpp/opentelemetry-cpp-exporters_ostream-target.cmake'
```

So I assumed it was not necessary (any more) to have it at all.

The assumption was wrong, because while substituteInPlace indeed fails for one of the files, it still substitutes in others. I thought a substitution in any of the files is sufficient to make it pass, while there must be at least a substitution per file.

If I don't forget, I will add a comment on the next bump explaining why we have to use `--replace-quiet` instead of the more common (and IMO safer for detecting bitrot) `--replace-fail`.
