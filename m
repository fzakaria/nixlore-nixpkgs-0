From: "lnk3" <lnk3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webeep-sync: init at 1.0.3-unstable-2024-04-30
Date: Sun, 29 Mar 2026 11:53:41 +0000
Message-ID: <501366.rc3006094899@nixpkgs.nixlore.dev>
In-Reply-To: <501366.rc3006055458@nixpkgs.nixlore.dev>
References: <501366@nixpkgs.nixlore.dev> <501366.rc3006055458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501366#discussion_r3006094899
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webeep-sync/package.nix b/pkgs/by-name/we/webeep-sync/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +      hash = "sha256-CQt/bjMgx9CQydRDUJ9ZWI9tAuibkFobFSPBXTY66Zo=";
> +    })
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    export HOME=$(mktemp -d)
> +    pnpm run package | cat || true

Piping to `cat` removes the coloring and spinners from pnpm. makes the output in nix log more like normal text.

The `|| true` is because packaging will fail since it tries to download from github the dependencies. We don't care since we got them in the store ourselfes, so I just OR it with true to not make the buildPhase error out.
