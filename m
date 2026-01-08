From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: 2.2.15 -> 2.2.16
Date: Thu, 08 Jan 2026 05:11:07 +0000
Message-ID: <477679.rc2670886166@nixpkgs.nixlore.dev>
In-Reply-To: <477679.rc2670590228@nixpkgs.nixlore.dev>
References: <477679@nixpkgs.nixlore.dev> <477679.rc2670590228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477679#discussion_r2670886166
X-GitHub-Login: ameertaweel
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

My bad for missing this issue. Thanks @emilylange for catching it and @adamcstephens for the quick fix.
