From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdserve: init at 0.4.0
Date: Mon, 29 Sep 2025 15:25:42 +0000
Message-ID: <447058.rc2388388273@nixpkgs.nixlore.dev>
In-Reply-To: <447058.rc2386937735@nixpkgs.nixlore.dev>
References: <447058@nixpkgs.nixlore.dev> <447058.rc2386937735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447058#discussion_r2388388273
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdserve/package.nix b/pkgs/by-name/md/mdserve/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  checkFlags =
> +    [ ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      # times out on darwin in CI (can't replicate locally)
> +      "--skip test_file_modification_updates_via_websocket"
> +    ];

updated comment - nixpkgs-review specifically
