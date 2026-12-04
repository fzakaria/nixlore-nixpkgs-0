From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Fri, 04 Dec 2026 15:05:21 +0000
Message-ID: <432725.rc4801555487@nixpkgs.nixlore.dev>
In-Reply-To: <432725.rc4799291495@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev> <432725.rc4799291495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#discussion_r4801555487
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-tools/package.nix b/pkgs/by-name/gz/gz-tools/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    versionCheckHook
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = "gz-tools";
> +    };
> +    tests.version = testers.testVersion;

Fair. I've removed the comment. The VersionCheckHook executes "${meta.mainProgram} --version}". The `meta.mainProgram` program `gz` doesn't has this flag. Therefore, this hook won't work. Ähm... When did I add a `versionCheckHook` to this package? However, seems to work. So... call it paranoid addition?
