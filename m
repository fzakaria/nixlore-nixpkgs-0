From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.apache_datasketches: fix build with gcc15; update
Date: Sat, 18 Apr 2026 14:20:49 +0000
Message-ID: <511077.rc3105305784@nixpkgs.nixlore.dev>
In-Reply-To: <511077.patch.51be85b9f9a4@nixpkgs.nixlore.dev>
References: <511077@nixpkgs.nixlore.dev> <511077.patch.51be85b9f9a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511077#discussion_r3105305784
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix b/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix
> @@ -41,10 +42,19 @@ postgresqlBuildExtension (finalAttrs: {
> [...]
> +      extraPrefix = "datasketches-cpp/";
> +    })
> +  ];
> +
> +  prePatch = ''
>      cp -r ../${cpp_src.name} .
> -    runHook postPatch
> +    chmod -R +w ${cpp_src.name}

`cp --no-preserve=mode -r ../${cpp_src.name} .` would be easier I think?
