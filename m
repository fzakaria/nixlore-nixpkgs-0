From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argonaut: init at 2.14.1
Date: Fri, 30 Jan 2026 15:47:04 +0000
Message-ID: <474068.rc2746879180@nixpkgs.nixlore.dev>
In-Reply-To: <474068.rc2744138124@nixpkgs.nixlore.dev>
References: <474068@nixpkgs.nixlore.dev> <474068.rc2744138124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474068#discussion_r2746879180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argonaut/package.nix b/pkgs/by-name/ar/argonaut/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  # Skip tests as Nix has limited network access
> +  checkFlags = [
> +    "-skip=TestLoadPool|TestNewHTTP"
> +  ];
> +  postInstall = ''
> +    mv $out/bin/app $out/bin/argonaut
> +  '';

Go names the executable after the directory the files are in https://github.com/darksworm/argonaut/tree/main/cmd/app

So that would need to be renamed, the quickest thing is, if we adjust that.
