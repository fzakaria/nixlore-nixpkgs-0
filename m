From: "MarkusZoppelt" <MarkusZoppelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunk: init at 0.16.0
Date: Mon, 15 Jun 2026 06:28:05 +0000
Message-ID: <517626.rc3411417687@nixpkgs.nixlore.dev>
In-Reply-To: <517626.rc3410260067@nixpkgs.nixlore.dev>
References: <517626@nixpkgs.nixlore.dev> <517626.rc3410260067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517626#discussion_r3411417687
X-GitHub-Login: MarkusZoppelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  ];
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    cp -R ${node_modules}/. .
> +    chmod -R u+w node_modules || true
> +    find packages -type d -name node_modules -exec chmod -R u+w {} \; || true

removed the unnecessary `|| true`
