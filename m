From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: 2.2.15 -> 2.2.16
Date: Thu, 08 Jan 2026 01:44:33 +0000
Message-ID: <477679.rc2670590228@nixpkgs.nixlore.dev>
In-Reply-To: <477679.patch.b39e8e0f2621@nixpkgs.nixlore.dev>
References: <477679@nixpkgs.nixlore.dev> <477679.patch.b39e8e0f2621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477679#discussion_r2670590228
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miniflux/package.nix b/pkgs/by-name/mi/miniflux/package.nix
> @@ -9,20 +9,24 @@
> [...]
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  checkFlags = [ "-skip=TestClient" ]; # skip client tests as they require network access
> +  # skip tests that require network access
> +  checkFlags = [
> +    "-skip=TestClient"
> +    "-skip=TestResolvesToPrivateIP"
> +  ];

You can't pass multiple `-skip=` to `go test`. What is actually happening here is `-skip=TestResolvesToPrivateIP` shadows `-skip=TestClient`.

If you want to skip multiple go tests, you have to use a regex, e.g. `-skip=TestClient|TestResolvesToPrivateIP`.
Your solution only works because `TestClient` does no longer exist.
