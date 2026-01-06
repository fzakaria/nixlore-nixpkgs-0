From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dylib: init at 3.0.1
Date: Tue, 06 Jan 2026 15:29:01 +0000
Message-ID: <476097.rc2665315948@nixpkgs.nixlore.dev>
In-Reply-To: <476097.patch.dd436857ed74@nixpkgs.nixlore.dev>
References: <476097@nixpkgs.nixlore.dev> <476097.patch.dd436857ed74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476097#discussion_r2665315948
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dy/dylib/package.nix b/pkgs/by-name/dy/dylib/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DDYLIB_BUILD_TESTS=OFF"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {

```suggestion
  meta = {
```

It's preferred to not use `with lib` here (see #208242).
