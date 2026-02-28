From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcp: init at 0.22.8
Date: Sat, 28 Feb 2026 19:26:33 +0000
Message-ID: <495264.rc2867797965@nixpkgs.nixlore.dev>
In-Reply-To: <495264.patch.546ba5562496@nixpkgs.nixlore.dev>
References: <495264@nixpkgs.nixlore.dev> <495264.patch.546ba5562496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495264#discussion_r2867797965
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dcp/package.nix b/pkgs/by-name/dc/dcp/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    ];
> +
> +  # The dcptun binary should be named dcptun_c for compatibility
> +  # https://github.com/microsoft/dcp/blob/3146b1dd5b2ea283947f846a55bf2e01c294e2ba/Makefile#L103
> +  postInstall = ''
> +    mv $out/bin/dcptun $out/bin/dcptun_c
> +
> +    installShellCompletion --cmd dcp \

```suggestion
  '' +lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd dcp \
```
