From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leviculum: init at 0.6.0
Date: Sun, 14 Jun 2026 20:53:57 +0000
Message-ID: <531781.rc3410227198@nixpkgs.nixlore.dev>
In-Reply-To: <531781.patch.84052d763b06@nixpkgs.nixlore.dev>
References: <531781@nixpkgs.nixlore.dev> <531781.patch.84052d763b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531781#discussion_r3410227198
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leviculum/package.nix b/pkgs/by-name/le/leviculum/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  # Most of the tests are failing, I couldn't figure out how to fix them, so I disable them for now.
> +  doCheck = false;
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckHookProgram = "${placeholder "out"}/bin/lnsd";

It seems this did not take affect? 

> versionCheckHook: /nix/store/8i73p8f7yha1m7hff3plcclbxp4dmqfj-leviculum-0.6.0/bin/leviculum 

We probably could just set the `meta.mainProgram` and it will be picked up.
