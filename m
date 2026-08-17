From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratatouille: init at 0.90.0
Date: Mon, 17 Aug 2026 02:49:11 +0000
Message-ID: <548266.rc3793532864@nixpkgs.nixlore.dev>
In-Reply-To: <548266.patch.d9148c94336c@nixpkgs.nixlore.dev>
References: <548266@nixpkgs.nixlore.dev> <548266.patch.d9148c94336c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548266#discussion_r3793532864
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratatouille/package.nix b/pkgs/by-name/ra/ratatouille/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${finalAttrs.version}"
> +  ];
> +
> +  postInstall = ''
> +    ln -s ratatouille "$out/bin/rat"

Please `install` this instead of symlinking it; I'm not sure that would even work after a garbage collection.
