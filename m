From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webeep-sync: init at 1.0.3-unstable-2024-04-30
Date: Sun, 29 Mar 2026 11:25:05 +0000
Message-ID: <501366.rc3006053877@nixpkgs.nixlore.dev>
In-Reply-To: <501366.patch.26e9b1967982@nixpkgs.nixlore.dev>
References: <501366@nixpkgs.nixlore.dev> <501366.patch.26e9b1967982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501366#discussion_r3006053877
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webeep-sync/package.nix b/pkgs/by-name/we/webeep-sync/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +      url = "https://github.com/gilbertobrambilla/webeep-sync/commit/39f688799cd44817a65905d930bf182fd824c5ee.patch?full_index=1";
> +      hash = "sha256-CQt/bjMgx9CQydRDUJ9ZWI9tAuibkFobFSPBXTY66Zo=";
> +    })
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    export HOME=$(mktemp -d)

Can we use `writableTmpDirAsHomeHook` instead?
